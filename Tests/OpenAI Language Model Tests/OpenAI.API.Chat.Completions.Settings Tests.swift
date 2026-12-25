#if LanguageModel
    import JSON
    import JSON_Schema
    import Language_Model
    import Language_Model_Test_Support
    import OpenAI
    import OpenAI_Language_Model
    import OpenAI_Test_Support
    import Testing
    import Time

    extension OpenAI.API.Chat.Completions.Settings {
        @Suite struct Unit {
            static let completions = OpenAI.API.Chat.Completions.Settings(model: "gpt-test", limit: 256)

            static let turn = Language.Model.Turn(
                instructions: "Answer briefly.",
                entries: [
                    .person("What is a tarn?"),
                    .model(
                        "Looking it up.",
                        uses: [.init(id: "call_1", name: "lookup", arguments: #"{"word":"tarn"}"#)]
                    ),
                    .result(.init(id: "call_1", text: "A small mountain lake.")),
                    .model("", uses: [.init(id: "call_2", name: "lookup", arguments: #"{"word":"cirque"}"#)]),
                    .result(.init(id: "call_2", text: "A bowl-shaped hollow.")),
                    .model("A mountain lake in a cirque."),
                    .person("Thanks."),
                ],
                tools: [
                    .init(
                        name: "lookup",
                        description: "Looks a word up.",
                        parameters: [
                            .init(name: "word", description: "The word."),
                            .init(name: "language", description: "The language.", required: false),
                        ]
                    )
                ]
            )

            static let documented = #"""
                {"messages":[\#
                {"content":"Answer briefly.","role":"system"},\#
                {"content":"What is a tarn?","role":"user"},\#
                {"role":"assistant","content":"Looking it up.","tool_calls":[{"id":"call_1","type":"function","function":{"name":"lookup","arguments":"{\"word\":\"tarn\"}"}}]},\#
                {"role":"tool","content":"A small mountain lake.","tool_call_id":"call_1"},\#
                {"role":"assistant","tool_calls":[{"id":"call_2","type":"function","function":{"name":"lookup","arguments":"{\"word\":\"cirque\"}"}}]},\#
                {"role":"tool","content":"A bowl-shaped hollow.","tool_call_id":"call_2"},\#
                {"role":"assistant","content":"A mountain lake in a cirque."},\#
                {"content":"Thanks.","role":"user"}],\#
                "model":"gpt-test",\#
                "max_completion_tokens":256,\#
                "tools":[{"type":"function","function":{"name":"lookup","description":"Looks a word up.",\#
                "parameters":{"type":"object","properties":{\#
                "word":{"type":"string","description":"The word."},\#
                "language":{"type":"string","description":"The language."}},\#
                "required":["word"]}}}]}
                """#

            static func completion(
                _ message: OpenAI.ChatCompletionResponseMessage,
                usage: OpenAI.CompletionUsage? = nil
            ) -> OpenAI.CreateChatCompletionResponse {
                .init(
                    id: "chatcmpl-1",
                    choices: [.init(finishReason: .stop, index: 0, message: message)],
                    created: 1_796_119_200,
                    model: "gpt-test",
                    object: "chat.completion",
                    usage: usage
                )
            }

            static func call(_ id: String, _ arguments: String) -> OpenAI.ChatCompletionResponseMessage.ToolCalls {
                .chatCompletionMessageToolCall(
                    .init(id: id, type: "function", function: .init(name: "lookup", arguments: arguments))
                )
            }

            static let completion = completion(
                .init(
                    role: "assistant",
                    content: "Let me look.",
                    toolCalls: [call("call_a", #"{"word":"tarn"}"#), call("call_b", #"{"word":"cirque"}"#)]
                ),
                usage: .init(completionTokens: 12, promptTokens: 30, totalTokens: 42)
            )

            static let reply = Language.Model.Reply(
                text: "Let me look.",
                uses: [
                    .init(id: "call_a", name: "lookup", arguments: #"{"word":"tarn"}"#),
                    .init(id: "call_b", name: "lookup", arguments: #"{"word":"cirque"}"#),
                ],
                tokens: 42
            )

            actor Sent {
                var requests: [OpenAI.API.Chat.Completions.Request.Create] = []
                func append(_ request: OpenAI.API.Chat.Completions.Request.Create) { requests.append(request) }
            }

            static func api(
                _ answer: Result<OpenAI.CreateChatCompletionResponse, OpenAI.Failure>,
                sent: Sent = Sent()
            ) -> OpenAI.API.Chat.Completions {
                OpenAI.API.creating { request throws(OpenAI.Failure) in
                    await sent.append(request)
                    return try answer.get()
                }.chat.completions
            }

            static func streams(
                _ answer: Result<Void, OpenAI.Failure> = .success(()),
                sent: Sent = Sent(),
                chunks: @escaping @Sendable () -> OpenAI.Streams.Chunks = { .init([]) }
            ) -> OpenAI.Streams {
                OpenAI.Streams(chat: { input throws(OpenAI.Failure) in
                    await sent.append(input.request)
                    try answer.get()
                    return chunks()
                })
            }

            static func model(
                _ answer: Result<OpenAI.CreateChatCompletionResponse, OpenAI.Failure>,
                sent: Sent = Sent()
            ) -> Language.Model {
                completions.model(over: api(answer, sent: sent), streaming: streams())
            }
        }
    }

    extension OpenAI.API.Chat.Completions.Settings.Unit {
        @Test func `a turn with every kind of entry writes the documented request`() throws {
            let coder = OpenAI.API.Chat.Completions.Request.Create.coder
            let request = Self.completions.request(Self.turn)
            #expect(try coder.json(request).serialize() == Self.documented)
            #expect(try coder.parse(Self.documented) == request)
        }

        @Test(.timeLimit(.minutes(1))) func `the request is the turn's request`() async throws {
            let sent = Sent()
            let model = Self.model(.success(Self.completion), sent: sent)
            _ = try await model(Self.turn)
            #expect(await sent.requests == [Self.completions.request(Self.turn)])
        }

        @Test func `a turn with no tools sends no tools`() {
            let request = Self.completions.request(.init(entries: [.person("Hi.")]))
            #expect(request.tools == nil)
            #expect(request.messages == [.chatCompletionRequestUserMessage(.init(content: .text("Hi."), role: "user"))])
        }

        @Test func `a turn with a shape sends it as a strict JSON schema response format`() throws {
            let schema: JSON = [
                "type": "object",
                "properties": ["sender": ["type": "string"]],
                "required": ["sender"],
                "additionalProperties": false,
            ]
            let turn = Language.Model.Turn(entries: [.person("Who sent it?")], shape: try JSON_Schema(schema.value))
            let request = Self.completions.request(turn)
            let format = OpenAI.ResponseFormatJsonSchema(
                type: "json_schema",
                jsonSchema: .init(name: "reply", schema: schema, strict: true)
            )
            #expect(request.responseFormat == .responseFormatJsonSchema(format))
            #expect(Self.completions.request(.init(entries: [.person("Hi.")])).responseFormat == nil)
        }

        @Test(.timeLimit(.minutes(1))) func `a shaped answer reads back as its value`() async throws {
            let shape = try JSON_Schema(["type": "object", "required": .array(.init(["sender"]))])
            let completion = Self.completion(.init(role: "assistant", content: #"{"sender":"Ada"}"#))
            let model = Self.model(.success(completion))
            #expect(try await model(.init(entries: [.person("Who sent it?")]), shape: shape) == ["sender": "Ada"])
        }

        @Test(.timeLimit(.minutes(1))) func `an answer with text, tool calls and usage reads back`() async throws {
            let model = Self.model(.success(Self.completion))
            #expect(try await model(Self.turn) == Self.reply)
        }

        @Test(.timeLimit(.minutes(1))) func `an answer with text only and no usage reads back`() async throws {
            let model = Self.model(.success(Self.completion(.init(role: "assistant", content: "A mountain lake."))))
            #expect(try await model(Self.turn) == .init(text: "A mountain lake."))
        }

        @Test func `an answer with no content reads back with empty text`() throws {
            #expect(try Self.completions.reply(Self.completion(.init(role: "assistant"))).text.isEmpty)
        }

        @Test func `an answer with a call the turn did not offer is malformed`() {
            let custom = OpenAI.ChatCompletionMessageCustomToolCall(id: "c", type: "custom", custom: .init(name: "f", input: "x"))
            let message = OpenAI.ChatCompletionResponseMessage(
                role: "assistant",
                toolCalls: [.chatCompletionMessageCustomToolCall(custom)]
            )
            #expect(throws: Language.Model.Error(.malformed)) {
                try Self.completions.reply(Self.completion(message))
            }
        }

        @Test(.timeLimit(.minutes(1))) func `a refusal fails with the status and the error's type and message`() async throws {
            let error = OpenAI.ErrorDetail(message: "Slow down.", type: "rate_limit_exceeded")
            let model = Self.model(.failure(.refused(error, .init(429))))
            await #expect(throws: Language.Model.Error(.rejected("429 rate_limit_exceeded: Slow down."))) {
                try await model(Self.turn)
            }
            let bare = Self.model(.failure(.refused(nil, .init(502))))
            await #expect(throws: Language.Model.Error(.rejected("502"))) { try await bare(Self.turn) }
        }

        @Test(.timeLimit(.minutes(1))) func `an answer that cannot be read, or has no choice, is malformed`() async throws {
            var empty = Self.completion
            empty.choices = []
            for model in [Self.model(.failure(.unreadable)), Self.model(.success(empty))] {
                await #expect(throws: Language.Model.Error.self) { try await model(Self.turn) }
                do throws(Language.Model.Error) {
                    _ = try await model(Self.turn)
                } catch {
                    #expect(error.reason == .malformed)
                }
            }
        }

        @Test(.timeLimit(.minutes(1))) func `an unreachable API fails`() async throws {
            await #expect(throws: Language.Model.Error(.unreachable)) {
                try await Self.model(.failure(.unreachable))(Self.turn)
            }
        }

        @Test func `the bound is the request's size in bytes plus the answer's limit`() {
            let size = UInt(Self.documented.utf8.count)
            #expect(Self.completions.bound(Self.turn) == Language.Model.Tokens(.init(size + 256)))
        }

        @Test(.timeLimit(.minutes(1))) func `a metered model reserves the bound and settles with the answer's usage`()
            async throws
        {
            let ledger = Ledger()
            let meter = Language.Model.Meter(
                reserve: { input throws(Language.Model.Meter.Error) in
                    await ledger.reserve(input.tokens)
                    return try Language.Model.Reservation(
                        tokens: input.tokens,
                        at: Time.Instant(secondsSinceUnixEpoch: 1_796_119_200),
                        in: .init { _ in .utc }
                    )
                },
                settle: { input in await ledger.settle(input.used) }
            )
            let model = Self.model(.success(Self.completion))
                .metered(by: meter, bound: Self.completions.bound)
            _ = try await model(Self.turn)
            #expect(await ledger.reserved == [Self.completions.bound(Self.turn)])
            #expect(await ledger.used == [42])
        }

        actor Ledger {
            var reserved: [Language.Model.Tokens] = []
            var used: [Language.Model.Tokens] = []

            func reserve(_ tokens: Language.Model.Tokens) { reserved.append(tokens) }

            func settle(_ tokens: Language.Model.Tokens) { used.append(tokens) }
        }
    }
#endif
