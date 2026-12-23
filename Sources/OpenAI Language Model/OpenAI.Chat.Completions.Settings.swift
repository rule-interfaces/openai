#if LanguageModel
    internal import IETF_RFC_8259
    internal import JSON_Schema
    public import Language_Model
    public import OpenAI

    extension OpenAI.Chat.Completions {
        public struct Settings: Sendable, Hashable {
            public var model: Language.Model.Name
            public var limit: Language.Model.Tokens

            public init(model: Language.Model.Name, limit: Language.Model.Tokens) {
                self.model = model
                self.limit = limit
            }
        }
    }

    extension OpenAI.Chat.Completions.Settings {
        public func request(_ turn: Language.Model.Turn) -> OpenAI.Chat.Completions.Request {
            request(turn, stream: false)
        }

        public func request(streaming turn: Language.Model.Turn) -> OpenAI.Chat.Completions.Request {
            request(turn, stream: true)
        }

        func request(_ turn: Language.Model.Turn, stream: Bool) -> OpenAI.Chat.Completions.Request {
            var messages: [OpenAI.Chat.Completions.Message] = []
            if !turn.instructions.isEmpty { messages.append(.system(.text(turn.instructions))) }
            for entry in turn.entries {
                switch entry {
                case .person(let text):
                    messages.append(.user(.text(text)))

                case .model(let text, let uses):
                    messages.append(
                        .assistant(
                            .init(
                                content: text.isEmpty ? nil : text,
                                toolCalls: uses.isEmpty
                                    ? nil
                                    : uses.map { .init(id: $0.id, name: $0.name, arguments: $0.arguments) }
                            )
                        )
                    )

                case .result(let result):
                    messages.append(.tool(.init(id: result.id, content: .text(result.text))))
                }
            }
            return OpenAI.Chat.Completions.Request(
                model: model.text,
                messages: messages,
                tools: turn.tools.isEmpty ? nil : turn.tools.map(Self.tool),
                format: turn.shape.map { .schema(name: "reply", schema: $0.value, strict: true) },
                stream: stream ? true : nil,
                maxCompletionTokens: limit.count,
                options: stream ? .init(includeUsage: true) : nil
            )
        }

        public func bound(_ turn: Language.Model.Turn) -> Language.Model.Tokens {
            Language.Model.Tokens(.init(UInt(request(turn).bytes.count))) + limit
        }

        static func tool(_ tool: Language.Model.Tool) -> OpenAI.Chat.Completions.Tool {
            let properties = tool.parameters.map {
                parameter -> (key: String, value: IETF.RFC.`8259`.Value) in
                (parameter.name, ["type": "string", "description": .string(parameter.description)])
            }
            let required = tool.parameters.filter(\.required).map {
                IETF.RFC.`8259`.Value.string($0.name)
            }
            let schema: IETF.RFC.`8259`.Value = .object(
                .init([
                    ("type", "object"),
                    ("properties", .object(.init(properties))),
                    ("required", .array(.init(required))),
                ])
            )
            return .init(name: tool.name, description: tool.description, parameters: schema)
        }
    }

    extension OpenAI.Chat.Completions.Settings {
        public func model(over completions: OpenAI.Chat.Completions) -> Language.Model {
            Language.Model(
                { input throws(Language.Model.Error) in
                    let completion: OpenAI.Chat.Completions.Completion
                    do throws(OpenAI.Failure) {
                        completion = try await completions.create(request(input.turn))
                    } catch {
                        throw Self.failure(error)
                    }
                    return try reply(completion)
                },
                stream: { input in pieces(input.turn, over: completions) },
                availabilities: { _ in .fixed(.available) }
            )
        }

        public func reply(
            _ completion: OpenAI.Chat.Completions.Completion
        ) throws(Language.Model.Error) -> Language.Model.Reply {
            let tokens = completion.usage.map { Language.Model.Tokens($0.total) }
            guard let message = completion.choices.first?.message else {
                throw Language.Model.Error(.malformed, tokens: tokens)
            }
            return Language.Model.Reply(
                text: message.content ?? "",
                uses: (message.toolCalls ?? []).map(Self.use),
                tokens: tokens
            )
        }

        static func use(_ call: OpenAI.Chat.Completions.Tool.Call) -> Language.Model.Use {
            .init(id: call.id, name: call.name, arguments: call.arguments)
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

    extension OpenAI.Chat.Completions.Settings {
        public func model(
            over completions: OpenAI.Chat.Completions,
            text: @escaping @Sendable (String) async -> Void
        ) -> Language.Model {
            Language.Model { input throws(Language.Model.Error) in
                try await pieces(input.turn, over: completions).reply { piece in
                    if !piece.text.isEmpty { await text(piece.text) }
                }
            }
        }

        public func pieces(
            _ turn: Language.Model.Turn,
            over completions: OpenAI.Chat.Completions
        ) -> Language.Model.Pieces {
            Language.Model.Pieces {
                var reader: OpenAI.Chat.Completions.Settings.Reader?
                return { () async throws(Language.Model.Error) -> Language.Model.Reply? in
                    if reader == nil {
                        do throws(OpenAI.Failure) {
                            reader = .init(try await completions.stream(request(streaming: turn)))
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
