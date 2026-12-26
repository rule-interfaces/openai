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

    @Suite
    struct `OpenAI.API.Chat.Completions.Settings Tests` {}

    extension `OpenAI.API.Chat.Completions.Settings Tests` {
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
                usage: usage
            )
        }

        static func call(_ id: String, _ arguments: String) -> OpenAI.ChatCompletionResponseMessage.ToolCalls {
            .chatCompletionMessageToolCall(
                .init(id: id, function: .init(name: "lookup", arguments: arguments))
            )
        }

        static let completion = completion(
            .init(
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
            _ answer: Result<HTTP.Stream<OpenAI.CreateChatCompletionStreamResponse, OpenAI.Failure>, OpenAI.Failure>,
            completion: Result<OpenAI.CreateChatCompletionResponse, OpenAI.Failure> = .failure(.unreadable),
            sent: Sent = Sent()
        ) -> OpenAI.API.Chat.Completions {
            OpenAI.API.creating(
                { _ throws(OpenAI.Failure) in try completion.get() },
                streaming: { request throws(OpenAI.Failure) in
                    await sent.append(request)
                    return try answer.get()
                }
            ).chat.completions
        }

        static func model(
            _ answer: Result<OpenAI.CreateChatCompletionResponse, OpenAI.Failure>,
            sent: Sent = Sent()
        ) -> Language.Model {
            completions.model(over: api(answer, sent: sent))
        }

        @Test func `a turn with every kind of entry writes the documented request`() throws {
            let coder = OpenAI.API.Chat.Completions.Request.Create.coder
            let request = Self.completions.request(Self.turn)
            #expect(try coder.json(request).serialize() == Self.documented)
            #expect(try coder.parse(Self.documented) == request)
        }

        @Test func `the request is the turn's request`() async throws {
            let sent = Sent()
            let model = Self.model(.success(Self.completion), sent: sent)
            _ = try await model(Self.turn)
            #expect(await sent.requests == [Self.completions.request(Self.turn)])
        }

        @Test func `a turn with no tools sends no tools`() {
            let request = Self.completions.request(.init(entries: [.person("Hi.")]))
            #expect(request.tools == nil)
            #expect(request.messages == [.chatCompletionRequestUserMessage(.init(content: .text("Hi.")))])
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
                jsonSchema: .init(name: "reply", schema: schema, strict: true)
            )
            #expect(request.responseFormat == .responseFormatJsonSchema(format))
            #expect(Self.completions.request(.init(entries: [.person("Hi.")])).responseFormat == nil)
        }

        @Test func `a shaped answer reads back as its value`() async throws {
            let shape = try JSON_Schema(["type": "object", "required": .array(.init(["sender"]))])
            let completion = Self.completion(.init(content: #"{"sender":"Ada"}"#))
            let model = Self.model(.success(completion))
            #expect(try await model(.init(entries: [.person("Who sent it?")]), shape: shape) == ["sender": "Ada"])
        }

        @Test func `an answer with text, tool calls and usage reads back`() async throws {
            let model = Self.model(.success(Self.completion))
            #expect(try await model(Self.turn) == Self.reply)
        }

        @Test func `an answer with text only and no usage reads back`() async throws {
            let model = Self.model(.success(Self.completion(.init(content: "A mountain lake."))))
            #expect(try await model(Self.turn) == .init(text: "A mountain lake."))
        }

        @Test func `an answer with no content reads back with empty text`() throws {
            #expect(try Self.completions.reply(Self.completion(.init())).text.isEmpty)
        }

        @Test func `an answer with a call the turn did not offer is malformed`() {
            let custom = OpenAI.ChatCompletionMessageCustomToolCall(id: "c", custom: .init(name: "f", input: "x"))
            let message = OpenAI.ChatCompletionResponseMessage(
                toolCalls: [.chatCompletionMessageCustomToolCall(custom)]
            )
            #expect(throws: Language.Model.Error(.malformed)) {
                try Self.completions.reply(Self.completion(message))
            }
        }

        @Test func `a refusal fails with the status and the error's type and message`() async throws {
            let error = OpenAI.ErrorDetail(message: "Slow down.", type: "rate_limit_exceeded")
            let model = Self.model(.failure(.refused(error, .init(429))))
            await #expect(throws: Language.Model.Error(.rejected("429 rate_limit_exceeded: Slow down."))) {
                try await model(Self.turn)
            }
            let bare = Self.model(.failure(.refused(nil, .init(502))))
            await #expect(throws: Language.Model.Error(.rejected("502"))) { try await bare(Self.turn) }
        }

        @Test func `an answer that cannot be read, or has no choice, is malformed`() async throws {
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

        @Test func `an unreachable API fails`() async throws {
            await #expect(throws: Language.Model.Error(.unreachable)) {
                try await Self.model(.failure(.unreachable))(Self.turn)
            }
        }

        @Test func `the bound is the request's size in bytes plus the answer's limit`() {
            let size = UInt(Self.documented.utf8.count)
            #expect(Self.completions.bound(Self.turn) == Language.Model.Tokens(.init(size + 256)))
        }

        @Test func `a metered model reserves the bound and settles with the answer's usage`()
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

        static func chunk(
            _ delta: OpenAI.ChatCompletionStreamResponseDelta,
            finish: OpenAI.CreateChatCompletionStreamResponse.Choices.FinishReason? = nil
        ) -> OpenAI.CreateChatCompletionStreamResponse {
            OpenAI.CreateChatCompletionStreamResponse(
                id: "chatcmpl-1",
                choices: [.init(delta: delta, index: 0, finishReason: finish)],
                created: 1_796_119_200,
                model: "gpt-test"
            )
        }

        static let events: [OpenAI.CreateChatCompletionStreamResponse] = [
            chunk(.init(content: "Let ", role: .assistant)),
            chunk(.init(content: "me look.")),
            chunk(
                .init(toolCalls: [.init(index: 0, id: "call_a", function: .init(name: "lookup", arguments: #"{"wo"#))])
            ),
            chunk(
                .init(toolCalls: [
                    .init(index: 0, function: .init(arguments: #"rd":"tarn"}"#)),
                    .init(
                        index: 1,
                        id: "call_b",
                        function: .init(name: "lookup", arguments: #"{"word":"cirque"}"#)
                    ),
                ])
            ),
            chunk(.init(), finish: .toolCalls),
            OpenAI.CreateChatCompletionStreamResponse(
                id: "chatcmpl-1",
                choices: [],
                created: 1_796_119_200,
                model: "gpt-test",
                usage: .init(completionTokens: 12, promptTokens: 30, totalTokens: 42)
            ),
        ]

        static func body(_ events: [OpenAI.CreateChatCompletionStreamResponse], ended: Bool = true, size: Int) throws -> [[Byte]] {
            let coder = OpenAI.CreateChatCompletionStreamResponse.coder
            let data = try events.map { try coder.json($0).serialize() } + (ended ? ["[DONE]"] : [])
            let bytes = [Byte](utf8: data.map { "data: \($0)\n\n" }.joined())
            return stride(from: 0, to: bytes.count, by: size).map {
                Array(bytes[$0..<min($0 + size, bytes.count)])
            }
        }

        actor Pieces {
            var texts: [String] = []
            func append(_ text: String) { texts.append(text) }
        }

        struct Wire: HTTP.Transport {
            struct Unanswered: Swift.Error {}

            var chunks: AsyncThrowingStream<[Byte], any Swift.Error>

            func send(_ request: HTTP.Router.Request) async throws(Unanswered) -> HTTP.Router.Response { throw Unanswered() }

            func stream(
                _ request: HTTP.Router.Request
            ) async throws(Unanswered) -> HTTP.Message.Response<AsyncThrowingStream<[Byte], any Swift.Error>> {
                .init(
                    status: .ok,
                    headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "text/event-stream"))],
                    content: chunks
                )
            }
        }

        static func wired(_ chunks: AsyncThrowingStream<[Byte], any Swift.Error>) -> OpenAI.API.Chat.Completions {
            OpenAI.API(over: Wire(chunks: chunks)).chat.completions
        }

        static func streaming(_ pieces: [[Byte]], error: (any Swift.Error)? = nil) -> OpenAI.API.Chat.Completions {
            Self.wired(
                AsyncThrowingStream { continuation in
                    for piece in pieces { continuation.yield(piece) }
                    continuation.finish(throwing: error)
                }
            )
        }

        static func streamed(_ streams: OpenAI.API.Chat.Completions) -> Language.Model {
            completions.model(over: streams)
        }

        @Test(arguments: [1, 7, 64, 100_000])
        func `the streamed answer equals the unstreamed one for the same events`(size: Int) async throws {
            let pieces = Pieces()
            let streamed = Self.completions.model(
                over: Self.streaming(try Self.body(Self.events, size: size))
            ) {
                await pieces.append($0)
            }
            let unstreamed = Self.model(.success(Self.completion))
            let reply = try await streamed(Self.turn)
            #expect(reply == Self.reply)
            #expect(try await unstreamed(Self.turn) == reply)
            #expect(await pieces.texts == ["Let ", "me look."])
        }

        @Test func `a streamed request asks for a stream with its usage`() async throws {
            let sent = Sent()
            let model = Self.completions.model(over: Self.streams(.success(.init(Self.events)), sent: sent)) { _ in }
            _ = try await model(Self.turn)
            var expected = Self.completions.request(Self.turn)
            expected.streamOptions = .init(includeUsage: true)
            #expect(await sent.requests == [expected])
            #expect(Self.completions.request(streaming: Self.turn) == expected)
        }

        @Test func `the model over completions is available`() async {
            var updates = Self.model(.success(Self.completion)).availabilities().makeAsyncIterator()
            #expect(await updates.next() == .available)
        }

        @Test func `a stream that is cut before its end fails as unreachable, with the tokens spent`() async throws {
            let model = Self.completions.model(
                over: Self.streaming(try Self.body(Self.events, ended: false, size: 5))
            ) { _ in }
            await #expect(throws: Language.Model.Error(.unreachable, tokens: 42)) { try await model(Self.turn) }
        }

        @Test func `a refused stream fails with its status`() async throws {
            let model = Self.completions.model(over: Self.streams(.failure(.refused(nil, .init(401))))) { _ in }
            await #expect(throws: Language.Model.Error(.rejected("401"))) { try await model(Self.turn) }
        }

        @Test func `a malformed event fails`() async throws {
            let chunks =
                try Self.body(Array(Self.events.prefix(2)), ended: false, size: 64) + [[Byte](utf8: "data: {oops\n\n")]
            let model = Self.completions.model(over: Self.streaming(chunks)) { _ in }
            await #expect(throws: Language.Model.Error(.malformed)) { try await model(Self.turn) }
        }

        @Test func `tool-call deltas without a name fail`() async throws {
            let events = [Self.chunk(.init(toolCalls: [.init(index: 0, id: "call_a", function: .init(arguments: "{}"))]))]
            let model = Self.completions.model(over: Self.streaming(try Self.body(events, size: 64))) { _ in }
            await #expect(throws: Language.Model.Error(.malformed)) { try await model(Self.turn) }
        }

        @Test func `a body that breaks fails as unreachable, with the usage read before`() async throws {
            struct Broken: Swift.Error {}
            let first = try Self.body(Array(Self.events.prefix(1)), ended: false, size: 64)
            let client = Self.streaming(first, error: Broken())
            let model = Self.completions.model(over: client) { _ in }
            await #expect(throws: Language.Model.Error(.unreachable)) { try await model(Self.turn) }
        }

        static let split: [Language.Model.Reply] = [
            .init(text: "Let "), .init(text: "me look."), .init(text: "", uses: Self.reply.uses), .init(text: "", tokens: 42),
        ]

        @Test(arguments: [1, 64, 100_000])
        func `the stream gives text as it grows, uses once whole and the tokens last`(size: Int) async throws {
            let model = try Self.streamed(Self.streaming(Self.body(Self.events, size: size)))
            var pieces: [Language.Model.Reply] = []
            for try await piece in model.stream(Self.turn) { pieces.append(piece) }
            #expect(pieces == Self.split)
        }

        @Test func `the laws hold for the model in both forms`() async throws {
            let answers = Self.streams(.success(.init(Self.events)), completion: .success(Self.completion))
            let refusals = Self.streams(
                .failure(.refused(nil, .init(401))),
                completion: .failure(.refused(nil, .init(401)))
            )
            for completions in [answers, refusals] {
                let model = Self.completions.model(over: completions)
                #expect(await Language.Model.Laws.agreement(model, Self.turn))
                #expect(await Language.Model.Laws.tokens(model, Self.turn))
                #expect(await Language.Model.Laws.end(model, Self.turn))
            }
        }

        @Test func `a use without a finish reason comes at the end of the stream`() async throws {
            let events = Self.events.enumerated().filter { $0.offset != 4 }.map(\.element)
            let model = try Self.streamed(Self.streaming(Self.body(events, size: 64)))
            var pieces: [Language.Model.Reply] = []
            for try await piece in model.stream(Self.turn) { pieces.append(piece) }
            #expect(pieces.last == .init(text: "", uses: Self.reply.uses, tokens: 42))
            #expect(pieces.count == 3)
        }

        @Test func `an error in the middle comes after the pieces before it, with the tokens spent`() async throws {
            let usage = Self.events[5]
            let body = try Self.body([Self.events[0], usage], ended: false, size: 64) + [[Byte](utf8: "data: {oops\n\n")]
            let model = Self.streamed(Self.streaming(body))
            var texts: [String] = []
            do throws(Language.Model.Error) {
                for try await piece in model.stream(Self.turn) { texts.append(piece.text) }
                Issue.record("the stream ended without its error")
            } catch {
                #expect(error == Language.Model.Error(.malformed, tokens: 42))
            }
            #expect(texts == ["Let "])
        }

        @Test func `a reader that stops asks for no more chunks`() async throws {
            let (stream, continuation) = AsyncThrowingStream<[Byte], any Swift.Error>.makeStream()
            for piece in try Self.body(Array(Self.events.prefix(1)), ended: false, size: 100_000) { continuation.yield(piece) }
            let model = Self.streamed(Self.wired(stream))
            for try await piece in model.stream(Self.turn) {
                #expect(piece == Self.split[0])
                break
            }
        }

        @Test func `a cancelled reader gets the error of a cancelled call`() async throws {
            let (stream, continuation) = AsyncThrowingStream<[Byte], any Swift.Error>.makeStream()
            for piece in try Self.body(Array(Self.events.prefix(1)), ended: false, size: 100_000) { continuation.yield(piece) }
            let model = Self.streamed(Self.wired(stream))
            let (started, began) = AsyncStream<Void>.makeStream()
            let task = Task {
                for try await _ in model.stream(Self.turn) { began.yield() }
            }
            for await _ in started { break }
            task.cancel()
            await #expect(throws: Language.Model.Error(.cancelled)) { try await task.value }
            continuation.finish()
        }
    }
#endif
