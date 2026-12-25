#if LanguageModel
    import Language_Model
    import Language_Model_Test_Support
    import OpenAI
    import OpenAI_Language_Model
    import Testing

    extension OpenAI.API.Chat.Completions.Settings.Unit {
        typealias Chunk = OpenAI.CreateChatCompletionStreamResponse

        static func chunk(_ delta: OpenAI.ChatCompletionStreamResponseDelta, finish: OpenAI.CreateChatCompletionStreamResponse.Choices.FinishReason? = nil) -> Chunk {
            Chunk(
                id: "chatcmpl-1",
                choices: [.init(delta: delta, index: 0, finishReason: finish)],
                created: 1_796_119_200,
                model: "gpt-test",
                object: "chat.completion.chunk"
            )
        }

        static let events: [OpenAI.Streams.Event] = [
            .chunk(chunk(.init(content: "Let ", role: .assistant))),
            .chunk(chunk(.init(content: "me look."))),
            .chunk(
                chunk(
                    .init(toolCalls: [.init(index: 0, id: "call_a", function: .init(name: "lookup", arguments: #"{"wo"#))])
                )
            ),
            .chunk(
                chunk(
                    .init(toolCalls: [
                        .init(index: 0, function: .init(arguments: #"rd":"tarn"}"#)),
                        .init(
                            index: 1,
                            id: "call_b",
                            function: .init(name: "lookup", arguments: #"{"word":"cirque"}"#)
                        ),
                    ])
                )
            ),
            .chunk(chunk(.init(), finish: .toolCalls)),
            .chunk(
                Chunk(
                    id: "chatcmpl-1",
                    choices: [],
                    created: 1_796_119_200,
                    model: "gpt-test",
                    object: "chat.completion.chunk",
                    usage: .init(completionTokens: 12, promptTokens: 30, totalTokens: 42)
                )
            ),
            .done,
        ]

        static func body(_ events: [OpenAI.Streams.Event], size: Int) throws -> [[Byte]] {
            let bytes = [Byte](utf8: try events.map { "data: \(try $0.data())\n\n" }.joined())
            return stride(from: 0, to: bytes.count, by: size).map {
                Array(bytes[$0..<min($0 + size, bytes.count)])
            }
        }

        actor Pieces {
            var texts: [String] = []
            func append(_ text: String) { texts.append(text) }
        }

        static func chunks(_ pieces: [[Byte]]) -> OpenAI.Streams.Chunks {
            OpenAI.Streams.Chunks(
                AsyncStream<[Byte]> { continuation in
                    for piece in pieces { continuation.yield(piece) }
                    continuation.finish()
                }
            )
        }

        static func streaming(
            _ pieces: [[Byte]],
            sent: Sent = Sent()
        ) -> OpenAI.Streams {
            Self.streams(sent: sent) { Self.chunks(pieces) }
        }

        static func streamed(_ streams: OpenAI.Streams) -> Language.Model {
            completions.model(over: api(.success(completion)), streaming: streams)
        }

        @Test(.timeLimit(.minutes(1)), arguments: [1, 7, 64, 100_000])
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

        @Test(.timeLimit(.minutes(1))) func `a streamed request asks for a stream with its usage`() async throws {
            let sent = Sent()
            let model = Self.completions.model(over: Self.streaming(try Self.body(Self.events, size: 64), sent: sent)) { _ in }
            _ = try await model(Self.turn)
            var expected = Self.completions.request(Self.turn)
            expected.stream = true
            expected.streamOptions = .init(includeUsage: true)
            #expect(await sent.requests == [expected])
            #expect(Self.completions.request(streaming: Self.turn) == expected)
        }

        @Test(.timeLimit(.minutes(1))) func `the model over completions is available`() async {
            var updates = Self.model(.success(Self.completion)).availabilities().makeAsyncIterator()
            #expect(await updates.next() == .available)
        }

        @Test(.timeLimit(.minutes(1))) func `a stream that ends without done reads to its end`() async throws {
            let model = Self.completions.model(
                over: Self.streaming(try Self.body(Array(Self.events.dropLast()), size: 5))
            ) { _ in }
            #expect(try await model(Self.turn) == Self.reply)
        }

        @Test(.timeLimit(.minutes(1))) func `a refused stream fails with its status`() async throws {
            let model = Self.completions.model(over: Self.streams(.failure(.refused(nil, .init(401))))) { _ in }
            await #expect(throws: Language.Model.Error(.rejected("401"))) { try await model(Self.turn) }
        }

        @Test(.timeLimit(.minutes(1))) func `a malformed event fails`() async throws {
            let chunks =
                try Self.body(Array(Self.events.prefix(2)), size: 64) + [[Byte](utf8: "data: {oops\n\n")]
            let model = Self.completions.model(over: Self.streaming(chunks)) { _ in }
            await #expect(throws: Language.Model.Error(.malformed)) { try await model(Self.turn) }
        }

        @Test(.timeLimit(.minutes(1))) func `tool-call deltas without a name fail`() async throws {
            let events: [OpenAI.Streams.Event] = [
                .chunk(Self.chunk(.init(toolCalls: [.init(index: 0, id: "call_a", function: .init(arguments: "{}"))]))),
                .done,
            ]
            let model = Self.completions.model(over: Self.streaming(try Self.body(events, size: 64))) { _ in }
            await #expect(throws: Language.Model.Error(.malformed)) { try await model(Self.turn) }
        }

        @Test(.timeLimit(.minutes(1))) func `a body that breaks fails as unreachable, with the usage read before`() async throws {
            struct Broken: Swift.Error {}
            let first = try Self.body(Array(Self.events.prefix(1)), size: 64)
            let client = Self.streams {
                OpenAI.Streams.Chunks(
                    AsyncThrowingStream<[Byte], any Swift.Error> { continuation in
                        for piece in first { continuation.yield(piece) }
                        continuation.finish(throwing: Broken())
                    }
                )
            }
            let model = Self.completions.model(over: client) { _ in }
            await #expect(throws: Language.Model.Error(.unreachable)) { try await model(Self.turn) }
        }

        static let split: [Language.Model.Reply] = [
            .init(text: "Let "), .init(text: "me look."), .init(text: "", uses: Self.reply.uses), .init(text: "", tokens: 42),
        ]

        @Test(.timeLimit(.minutes(1)), arguments: [1, 64, 100_000])
        func `the stream gives text as it grows, uses once whole and the tokens last`(size: Int) async throws {
            let model = try Self.streamed(Self.streaming(Self.body(Self.events, size: size)))
            var pieces: [Language.Model.Reply] = []
            for try await piece in model.stream(Self.turn) { pieces.append(piece) }
            #expect(pieces == Self.split)
        }

        @Test(.timeLimit(.minutes(1))) func `the laws hold for the model in both forms`() async throws {
            let usable = Self.streaming(try Self.body(Self.events, size: 64))
            let refused = Self.streams(.failure(.refused(nil, .init(401))))
            let answers = Self.api(.success(Self.completion))
            let refusals = Self.api(.failure(.refused(nil, .init(401))))
            for (completions, streams) in [(answers, usable), (refusals, refused)] {
                let model = Self.completions.model(over: completions, streaming: streams)
                #expect(await Language.Model.Laws.agreement(model, Self.turn))
                #expect(await Language.Model.Laws.tokens(model, Self.turn))
                #expect(await Language.Model.Laws.end(model, Self.turn))
            }
        }

        @Test(.timeLimit(.minutes(1))) func `a use without a finish reason comes at the end of the stream`() async throws {
            let events = Self.events.enumerated().filter { $0.offset != 4 }.map(\.element)
            let model = try Self.streamed(Self.streaming(Self.body(events, size: 64)))
            var pieces: [Language.Model.Reply] = []
            for try await piece in model.stream(Self.turn) { pieces.append(piece) }
            #expect(pieces.last == .init(text: "", uses: Self.reply.uses, tokens: 42))
            #expect(pieces.count == 3)
        }

        @Test(.timeLimit(.minutes(1))) func `an error in the middle comes after the pieces before it, with the tokens spent`() async throws {
            let usage = Self.events[5]
            let body = try Self.body([Self.events[0], usage], size: 64) + [[Byte](utf8: "data: {oops\n\n")]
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

        @Test(.timeLimit(.minutes(1))) func `a reader that stops asks for no more chunks`() async throws {
            let (stream, continuation) = AsyncStream<[Byte]>.makeStream()
            for piece in try Self.body(Array(Self.events.prefix(1)), size: 100_000) { continuation.yield(piece) }
            let model = Self.streamed(Self.streams { OpenAI.Streams.Chunks(stream) })
            for try await piece in model.stream(Self.turn) {
                #expect(piece == Self.split[0])
                break
            }
        }

        @Test(.timeLimit(.minutes(1))) func `a cancelled reader gets the error of a cancelled call`() async throws {
            let (stream, continuation) = AsyncStream<[Byte]>.makeStream()
            for piece in try Self.body(Array(Self.events.prefix(1)), size: 100_000) { continuation.yield(piece) }
            let model = Self.streamed(Self.streams { OpenAI.Streams.Chunks(stream) })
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
