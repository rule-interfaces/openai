#if LanguageModel
    internal import Cardinal
    internal import JSON
    internal import JSON_Schema
    public import Language_Model
    public import OpenAI

    extension OpenAI.API.Chat.Completions {
        public struct Settings: Sendable, Hashable {
            public var model: Language.Model.Name
            public var limit: Language.Model.Tokens

            public init(model: Language.Model.Name, limit: Language.Model.Tokens) {
                self.model = model
                self.limit = limit
            }
        }
    }

    extension OpenAI.API.Chat.Completions.Settings {
        public func request(_ turn: Language.Model.Turn) -> OpenAI.API.Chat.Completions.Request.Create {
            request(turn, stream: false)
        }

        public func request(streaming turn: Language.Model.Turn) -> OpenAI.API.Chat.Completions.Request.Create {
            request(turn, stream: true)
        }

        func request(_ turn: Language.Model.Turn, stream: Bool) -> OpenAI.API.Chat.Completions.Request.Create {
            var messages: [OpenAI.ChatCompletionRequestMessage] = []
            if !turn.instructions.isEmpty {
                messages.append(
                    .chatCompletionRequestSystemMessage(.init(content: .text(turn.instructions), role: "system"))
                )
            }
            messages += turn.entries.map(Self.message)
            return OpenAI.API.Chat.Completions.Request.Create(
                messages: messages,
                model: .text(model.text),
                maxCompletionTokens: Int64(clamping: UInt(limit.count)),
                responseFormat: turn.shape.map { shape in
                    .responseFormatJsonSchema(
                        .init(
                            type: "json_schema",
                            jsonSchema: .init(name: "reply", schema: JSON(shape.value), strict: true)
                        )
                    )
                },
                stream: stream ? true : nil,
                streamOptions: stream ? .init(includeUsage: true) : nil,
                tools: turn.tools.isEmpty ? nil : turn.tools.map(Self.tool)
            )
        }

        public func bound(_ turn: Language.Model.Turn) -> Language.Model.Tokens {
            var text: [UInt8] = []
            do throws(JSON.Error) {
                try OpenAI.API.Chat.Completions.Request.Create.coder.serialize(request(turn), into: &text)
            } catch {
                return limit
            }
            return Language.Model.Tokens(.init(UInt(text.count))) + limit
        }

        static func message(_ entry: Language.Model.Entry) -> OpenAI.ChatCompletionRequestMessage {
            switch entry {
            case .person(let text):
                .chatCompletionRequestUserMessage(.init(content: .text(text), role: "user"))

            case .model(let text, let uses):
                .chatCompletionRequestAssistantMessage(
                    .init(
                        role: "assistant",
                        content: text.isEmpty ? nil : .text(text),
                        toolCalls: uses.isEmpty
                            ? nil
                            : uses.map { use in
                                .chatCompletionMessageToolCall(
                                    .init(
                                        id: use.id,
                                        type: "function",
                                        function: .init(name: use.name, arguments: use.arguments)
                                    )
                                )
                            }
                    )
                )

            case .result(let result):
                .chatCompletionRequestToolMessage(
                    .init(role: "tool", content: .text(result.text), toolCallId: result.id)
                )
            }
        }

        static func tool(_ tool: Language.Model.Tool) -> OpenAI.API.Chat.Completions.Request.Create.Tools {
            let properties = tool.parameters.map { parameter -> (key: String, value: JSON) in
                (parameter.name, ["type": "string", "description": .string(parameter.description)])
            }
            let required = tool.parameters.filter(\.required).map { JSON.string($0.name) }
            return .chatCompletionTool(
                .init(
                    type: "function",
                    function: .init(
                        name: tool.name,
                        description: tool.description,
                        parameters: ["type": "object", "properties": .object(properties), "required": .array(required)]
                    )
                )
            )
        }
    }

    extension OpenAI.API.Chat.Completions.Settings {
        public func model(
            over completions: OpenAI.API.Chat.Completions,
            streaming streams: OpenAI.Streams
        ) -> Language.Model {
            Language.Model(
                { input throws(Language.Model.Error) in
                    let completion: OpenAI.CreateChatCompletionResponse
                    do throws(OpenAI.Failure) {
                        completion = try await completions.create(request(input.turn))
                    } catch {
                        throw Self.failure(error)
                    }
                    return try reply(completion)
                },
                stream: { input in pieces(input.turn, over: streams) },
                availabilities: { _ in .fixed(.available) }
            )
        }

        public func reply(
            _ completion: OpenAI.CreateChatCompletionResponse
        ) throws(Language.Model.Error) -> Language.Model.Reply {
            let tokens = completion.usage.flatMap(Self.tokens)
            guard let message = completion.choices.first?.message else {
                throw Language.Model.Error(.malformed, tokens: tokens)
            }
            var uses: [Language.Model.Use] = []
            for call in message.toolCalls ?? [] {
                guard case .chatCompletionMessageToolCall(let call) = call else {
                    throw Language.Model.Error(.malformed, tokens: tokens)
                }
                uses.append(Self.use(call))
            }
            return Language.Model.Reply(text: message.content ?? "", uses: uses, tokens: tokens)
        }

        static func tokens(_ usage: OpenAI.CompletionUsage) -> Language.Model.Tokens? {
            UInt(exactly: usage.totalTokens).map { Language.Model.Tokens(.init($0)) }
        }

        static func use(_ call: OpenAI.ChatCompletionMessageToolCall) -> Language.Model.Use {
            .init(id: call.id, name: call.function.name, arguments: call.function.arguments)
        }

        static func failure(_ failure: OpenAI.Failure, tokens: Language.Model.Tokens? = nil) -> Language.Model.Error {
            switch failure {
            case .refused(let error?, let status):
                Language.Model.Error(.rejected("\(status.code) \(error.type): \(error.message)"), tokens: tokens)

            case .refused(nil, let status):
                Language.Model.Error(.rejected("\(status.code)"), tokens: tokens)

            case .unreachable:
                Language.Model.Error(Task.isCancelled ? .cancelled : .unreachable, tokens: tokens)

            case .unreadable:
                Language.Model.Error(.malformed, tokens: tokens)
            }
        }
    }

    extension OpenAI.API.Chat.Completions.Settings {
        public func model(
            over streams: OpenAI.Streams,
            text: @escaping @Sendable (String) async -> Void
        ) -> Language.Model {
            Language.Model { input throws(Language.Model.Error) in
                try await pieces(input.turn, over: streams).reply { piece in
                    if !piece.text.isEmpty { await text(piece.text) }
                }
            }
        }

        public func pieces(
            _ turn: Language.Model.Turn,
            over streams: OpenAI.Streams
        ) -> Language.Model.Pieces {
            Language.Model.Pieces {
                var reader: OpenAI.API.Chat.Completions.Settings.Reader?
                return { () async throws(Language.Model.Error) -> Language.Model.Reply? in
                    if reader == nil {
                        do throws(OpenAI.Failure) {
                            reader = .init(try await streams.chat(request(streaming: turn)))
                        } catch {
                            throw Self.failure(error)
                        }
                    }
                    return try await reader?.next()
                }
            }
        }
    }
#endif
