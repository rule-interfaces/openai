import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import OpenAI
import OpenAI_Test_Support
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

extension OpenAI.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension OpenAI.API {
    static let request = OpenAI.API.Chat.Completions.Request.Create(
        messages: [.chatCompletionRequestUserMessage(.init(content: .text("Hello!")))],
        model: .text("gpt-test")
    )

    static let completion = OpenAI.CreateChatCompletionResponse(
        id: "chatcmpl-1",
        choices: [.init(finishReason: .stop, index: 0, message: .init(content: "Hi."))],
        created: 1_694_268_190,
        model: "gpt-test",
        usage: .init(completionTokens: 2, promptTokens: 9, totalTokens: 11)
    )

    static func content(_ request: HTTP.Router.Request) -> String {
        String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
    }
}

extension OpenAI.API.Test.Unit {
    @Test
    func `create is printed as POST /v1/chat/completions with the request as JSON`() throws {
        let call = OpenAI.API.Call.chat(.completions(.create(OpenAI.API.request)))
        let printed = try OpenAI.API.router.request(for: call)

        #expect(printed.method == .post)
        #expect(printed.target.reference == "/v1/chat/completions")
        #expect(printed.headers[.contentType].first?.text == "application/json")
        #expect(printed.headers[.accept].isEmpty)
        #expect(
            OpenAI.API.content(printed)
                == #"{"messages":[{"content":"Hello!","role":"user"}],"model":"gpt-test","stream":false}"#
        )
        #expect(try OpenAI.API.router.call(for: printed) == .chat(.completions(.create(OpenAI.API.request))))
        #expect(try OpenAI.API.Laws.reads(.chat(.completions(.create(OpenAI.API.request)))))
    }

    @Test
    func `stream is printed as the same POST with stream true and Accept text/event-stream, and read back as stream`() throws {
        let call = OpenAI.API.Call.chat(.completions(.createStream(OpenAI.API.request)))
        let printed = try OpenAI.API.router.request(for: call)

        #expect(printed.method == .post)
        #expect(printed.target.reference == "/v1/chat/completions")
        #expect(printed.headers[.accept].first?.text == "text/event-stream")
        #expect(
            OpenAI.API.content(printed)
                == #"{"messages":[{"content":"Hello!","role":"user"}],"model":"gpt-test","stream":true}"#
        )
        #expect(try OpenAI.API.router.call(for: printed) == call)
        #expect(try OpenAI.API.Laws.reads(call))
    }

    @Test
    func `the reference's streaming request is what createStream sends`() throws {
        let request = try OpenAI.API.Chat.Completions.Request.Create.coder.parse(Reference.Streaming.request)
        let printed = try OpenAI.API.router.request(for: .chat(.completions(.createStream(request))))
        #expect(try known(OpenAI.API.content(printed)) == known(Reference.Streaming.request))
    }
}

#if HTTPClient
    extension OpenAI.API.Test.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `the root over a fake answers create with the completion`() async throws {
            let api = OpenAI.API(over: HTTP.Client.answered(by: OpenAI.API.served(.answering(OpenAI.API.completion))))

            #expect(try await api.chat.completions.create(OpenAI.API.request) == OpenAI.API.completion)
        }

        @Test(.timeLimit(.minutes(1)))
        func `a streamed fixture answer is read as a sequence of chunks, to [DONE]`() async throws {
            let body = Reference.Streaming.events.map { "data: \($0)\n\n" }.joined() + "data: ignored after the end\n\n"
            let client = HTTP.Client(
                streaming: .answered { _ in
                    IETF.RFC.`9110`.Message.Response(
                        status: .ok,
                        headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "text/event-stream"))],
                        content: HTTP.Client.Body(chunks: [Array(body.utf8).map(Byte.init(bitPattern:))])
                    )
                }
            )
            var chunks: [OpenAI.CreateChatCompletionStreamResponse] = []
            for try await chunk in try await OpenAI.API(over: client).chat.completions.createStream(OpenAI.API.request) {
                chunks.append(chunk)
            }

            #expect(chunks.map { $0.choices.first?.delta.content } == ["", "Hello", nil])
            #expect(chunks.map { $0.choices.first?.finishReason } == [nil, nil, .stop])
        }

        @Test(.timeLimit(.minutes(1)))
        func `the chunks of a fake are served as server-sent events and read back`() async throws {
            let chunk = OpenAI.CreateChatCompletionStreamResponse(
                id: "chatcmpl-1",
                choices: [.init(delta: .init(content: "Hi"), index: 0)],
                created: 1,
                model: "gpt-test"
            )
            let api = OpenAI.API(
                over: HTTP.Client(
                    streaming: .answered { request in
                        let response = await OpenAI.API.served(.streaming([chunk, chunk]))(request)
                        return .init(
                            status: response.status,
                            headers: response.headers,
                            content: HTTP.Client.Body(chunks: [response.content ?? []])
                        )
                    }
                )
            )
            var chunks: [OpenAI.CreateChatCompletionStreamResponse] = []
            for try await chunk in try await api.chat.completions.createStream(OpenAI.API.request) { chunks.append(chunk) }

            #expect(chunks == [chunk, chunk])
        }

        @Test(.timeLimit(.minutes(1)))
        func `a stream that ends before [DONE] gives its chunks and then throws unreachable`() async throws {
            let body = "data: \(Reference.Streaming.events[0])\n\n"
            let client = HTTP.Client(
                streaming: .answered { _ in
                    IETF.RFC.`9110`.Message.Response(
                        status: .ok,
                        headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "text/event-stream"))],
                        content: HTTP.Client.Body(chunks: [Array(body.utf8).map(Byte.init(bitPattern:))])
                    )
                }
            )
            var chunks = try await OpenAI.API(over: client).chat.completions.createStream(OpenAI.API.request).makeAsyncIterator()

            #expect(try await chunks.next()?.choices.first?.delta.content?.isEmpty == true)
            await #expect(throws: OpenAI.Failure.unreachable) { _ = try await chunks.next() }
        }

        @Test(.timeLimit(.minutes(1)))
        func `an event that is not a chunk ends the sequence with unreadable`() async throws {
            let body = "data: {\"id\":1}\n\n"
            let client = HTTP.Client(
                streaming: .answered { _ in
                    IETF.RFC.`9110`.Message.Response(
                        status: .ok,
                        headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "text/event-stream"))],
                        content: HTTP.Client.Body(chunks: [Array(body.utf8).map(Byte.init(bitPattern:))])
                    )
                }
            )
            var chunks = try await OpenAI.API(over: client).chat.completions.createStream(OpenAI.API.request).makeAsyncIterator()

            await #expect(throws: OpenAI.Failure.unreadable) { _ = try await chunks.next() }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a refusal is the error of the body with the status`() async throws {
            let error = OpenAI.ErrorDetail(message: "Slow down.", type: "rate_limit_exceeded")
            let api = OpenAI.API(
                over: HTTP.Client.answered(by: OpenAI.API.served(.failing(.refused(error, .init(429)))))
            )

            await #expect(throws: OpenAI.Failure.refused(error, .init(429))) {
                _ = try await api.chat.completions.create(OpenAI.API.request)
            }
            await #expect(throws: OpenAI.Failure.refused(error, .init(429))) {
                _ = try await api.chat.completions.createStream(OpenAI.API.request)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a refusal whose body is not an error keeps its status`() async throws {
            let api = OpenAI.API(
                over: HTTP.Client.answered { _ in
                    IETF.RFC.`9110`.Message.Response(status: .init(502), content: Array("<html>".utf8).map(Byte.init(bitPattern:)))
                }
            )

            await #expect(throws: OpenAI.Failure.refused(nil, .init(502))) {
                _ = try await api.chat.completions.create(OpenAI.API.request)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a client that throws is unreachable`() async throws {
            let api = OpenAI.API(over: HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable })

            await #expect(throws: OpenAI.Failure.unreachable) { _ = try await api.chat.completions.create(OpenAI.API.request) }
        }
    }
#endif
