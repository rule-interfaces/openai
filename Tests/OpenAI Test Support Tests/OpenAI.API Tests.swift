import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import JSON
import OpenAI
import OpenAI_Test_Support
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite
struct `OpenAI.API Tests` {}

extension `OpenAI.API Tests` {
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

    @Test
    func `create is printed as POST /v1/chat/completions with the request as JSON`() throws {
        let call = OpenAI.API.Call.chat(.completions(.create(Self.request)))
        let printed = try OpenAI.API.router.request(for: call)

        #expect(printed.method == .post)
        #expect(printed.target.reference == "/v1/chat/completions")
        #expect(printed.headers[.contentType].first?.text == "application/json")
        #expect(printed.headers[.accept].isEmpty)
        #expect(
            Self.content(printed)
                == #"{"messages":[{"content":"Hello!","role":"user"}],"model":"gpt-test","stream":false}"#
        )
        #expect(try OpenAI.API.router.call(for: printed) == .chat(.completions(.create(Self.request))))
        #expect(try OpenAI.API.Laws.reads(.chat(.completions(.create(Self.request)))))
    }

    @Test
    func `stream is printed as the same POST with stream true and Accept text/event-stream, and read back as stream`() throws {
        let call = OpenAI.API.Call.chat(.completions(.createStream(Self.request)))
        let printed = try OpenAI.API.router.request(for: call)

        #expect(printed.method == .post)
        #expect(printed.target.reference == "/v1/chat/completions")
        #expect(printed.headers[.accept].first?.text == "text/event-stream")
        #expect(
            Self.content(printed)
                == #"{"messages":[{"content":"Hello!","role":"user"}],"model":"gpt-test","stream":true}"#
        )
        #expect(try OpenAI.API.router.call(for: printed) == call)
        #expect(try OpenAI.API.Laws.reads(call))
    }

    @Test
    func `the reference's streaming request is what createStream sends`() throws {
        let request = try OpenAI.API.Chat.Completions.Request.Create.coder.parse(Reference.Streaming.request)
        let printed = try OpenAI.API.router.request(for: .chat(.completions(.createStream(request))))
        #expect(try known(Self.content(printed)) == known(Reference.Streaming.request))
    }

    @Test(arguments: [
        Reference.Default.request, Reference.Functions.request, Reference.Image.request,
        Reference.Logprobs.request,
    ])
    func `every whole reference request decodes, and encodes back to the same JSON`(example: String) throws {
        let request = try OpenAI.API.Chat.Completions.Request.Create.coder.parse(example)
        #expect(try known(written(request)) == known(example))
    }

    @Test
    func `the reference's default request is a developer and a user message`() throws {
        let expected = OpenAI.API.Chat.Completions.Request.Create(
            messages: [
                .chatCompletionRequestDeveloperMessage(
                    .init(content: .text("You are a helpful assistant."))
                ),
                .chatCompletionRequestUserMessage(.init(content: .text("Hello!"))),
            ],
            model: .text("gpt-6.2-astra")
        )
        #expect(try OpenAI.API.Chat.Completions.Request.Create.coder.parse(Reference.Default.request) == expected)
    }

    @Test
    func `the reference's functions request holds the tool and the choice`() throws {
        let request = try OpenAI.API.Chat.Completions.Request.Create.coder.parse(Reference.Functions.request)
        guard case .chatCompletionTool(let tool) = request.tools?.first else {
            Issue.record("the tool is not a function")
            return
        }
        #expect(tool.function.name == "get_current_weather")
        #expect(tool.function.parameters?["required"] == ["location"])
        #expect(try request.toolChoice.map(written) == #""auto""#)
    }

    @Test(arguments: [
        #"{"type":"text"}"#,
        #"{"type":"json_object"}"#,
        #"{"type":"json_schema","json_schema":{"name":"reply","schema":{"type":"object"},"strict":true}}"#,
    ])
    func `every response format encodes back to the same JSON`(body: String) throws {
        #expect(try written(OpenAI.API.Chat.Completions.Request.Create.ResponseFormat.coder.parse(body)) == body)
    }

    @Test(arguments: [#""none""#, #""auto""#, #""required""#, #"{"type":"function","function":{"name":"f"}}"#])
    func `every tool choice encodes back to the same JSON`(body: String) throws {
        #expect(try written(OpenAI.ChatCompletionToolChoiceOption.coder.parse(body)) == body)
    }

    @Test
    func `a message of a role the description does not name is kept as it is`() throws {
        let body = #"{"messages":[{"role":"narrator","content":"N"}],"model":"m"}"#
        #expect(try written(OpenAI.API.Chat.Completions.Request.Create.coder.parse(body)) == body)
    }

    @Test
    func `a missing field and a field of another type are refused`() {
        #expect(throws: JSON.Error.self) { try OpenAI.API.Chat.Completions.Request.Create.coder.parse(#"{"messages":[]}"#) }
        #expect(throws: JSON.Error.self) {
            try OpenAI.API.Chat.Completions.Request.Create.coder.parse(#"{"messages":[],"model":"m","max_completion_tokens":"many"}"#)
        }
    }

    @Test(arguments: [
        Reference.Default.response, Reference.Image.response, Reference.Functions.response, Reference.Logprobs.response,
    ])
    func `every reference answer decodes, and encodes back to the same JSON`(example: String) throws {
        let completion = try OpenAI.CreateChatCompletionResponse.coder.parse(example)
        #expect(try known(written(completion)) == known(example))
    }

    @Test
    func `the reference's functions answer keeps the tool call, its arguments as text, and no content`() throws {
        let completion = try OpenAI.CreateChatCompletionResponse.coder.parse(Reference.Functions.response)
        let choice = try #require(completion.choices.first)
        #expect(choice.message.content == nil)
        let call = OpenAI.ChatCompletionMessageToolCall(
            id: "call_abc123",
            function: .init(name: "get_current_weather", arguments: "{\n\"location\": \"Boston, MA\"\n}")
        )
        #expect(choice.message.toolCalls == [.chatCompletionMessageToolCall(call)])
        #expect(choice.finishReason == .toolCalls)
        #expect(completion.usage?.totalTokens == 99)
    }

    @Test
    func `a finish reason the description does not name is kept, and an unknown field is ignored`() throws {
        let body =
            #"{"id":"c","zz_new":{"a":[1,2]},"object":"chat.completion","created":1,"model":"m","choices":[{"index":0,"message":{"role":"assistant","content":"Hi"},"finish_reason":"eos"}]}"#
        let completion = try OpenAI.CreateChatCompletionResponse.coder.parse(body)
        #expect(completion.choices.first?.finishReason == .other("eos"))
        #expect(completion.choices.first?.message.content == "Hi")
    }

    @Test
    func `the reference stream's events before the end decode to three chunks`() throws {
        let deltas = try Reference.Streaming.events.dropLast().map { data in
            try OpenAI.CreateChatCompletionStreamResponse.coder.parse(data).choices.first?.delta
        }
        #expect(deltas == [.init(content: "", role: .assistant), .init(content: "Hello"), .init()])
        #expect(Reference.Streaming.events.last == "[DONE]")
    }

    @Test(
        arguments: Reference.Streaming.events.dropLast() + [
            #"{"id":"chatcmpl-1","object":"chat.completion.chunk","created":1,"model":"m","choices":[{"index":0,"delta":{"role":"assistant","tool_calls":[{"index":0,"id":"call_abc123","type":"function","function":{"name":"get_current_weather","arguments":""}},{"index":1,"function":{"arguments":"{}"}}]},"finish_reason":null}]}"#,
            #"{"id":"chatcmpl-1","object":"chat.completion.chunk","created":1,"model":"m","choices":[],"usage":{"prompt_tokens":19,"completion_tokens":10,"total_tokens":29}}"#,
        ]
    )
    func `a chunk encodes back to the same JSON`(data: String) throws {
        #expect(try known(written(OpenAI.CreateChatCompletionStreamResponse.coder.parse(data))) == known(data))
    }

    @Test
    func `a chunk before the last of a stream asked for usage has a null usage, and an unknown field is ignored`() throws {
        let data =
            #"{"id":"chatcmpl-1","object":"chat.completion.chunk","created":1,"model":"m","zz_new":1,"choices":[{"index":0,"delta":{"content":"Hi","zz_new":1},"finish_reason":null}],"usage":null}"#
        let chunk = try OpenAI.CreateChatCompletionStreamResponse.coder.parse(data)
        #expect(chunk.usage == nil)
        #expect(chunk.choices.first?.delta == .init(content: "Hi"))
    }

    @Test
    func `text that is not JSON is refused`() {
        #expect(throws: JSON.Error.self) { try OpenAI.CreateChatCompletionStreamResponse.coder.parse("{") }
    }
}

#if HTTPClient
    extension `OpenAI.API Tests` {
        @Test
        func `the root over a fake answers create with the completion`() async throws {
            let api = OpenAI.API(over: HTTP.Client.answered(by: OpenAI.API.served(.answering(Self.completion))))

            #expect(try await api.chat.completions.create(Self.request) == Self.completion)
        }

        @Test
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
            for try await chunk in try await OpenAI.API(over: client).chat.completions.createStream(Self.request) {
                chunks.append(chunk)
            }

            #expect(chunks.map { $0.choices.first?.delta.content } == ["", "Hello", nil])
            #expect(chunks.map { $0.choices.first?.finishReason } == [nil, nil, .stop])
        }

        @Test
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
            for try await chunk in try await api.chat.completions.createStream(Self.request) { chunks.append(chunk) }

            #expect(chunks == [chunk, chunk])
        }

        @Test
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
            var chunks = try await OpenAI.API(over: client).chat.completions.createStream(Self.request).makeAsyncIterator()

            #expect(try await chunks.next()?.choices.first?.delta.content?.isEmpty == true)
            await #expect(throws: OpenAI.Failure.unreachable) { _ = try await chunks.next() }
        }

        @Test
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
            var chunks = try await OpenAI.API(over: client).chat.completions.createStream(Self.request).makeAsyncIterator()

            await #expect(throws: OpenAI.Failure.unreadable) { _ = try await chunks.next() }
        }

        @Test
        func `a refusal is the error of the body with the status`() async throws {
            let error = OpenAI.ErrorDetail(message: "Slow down.", type: "rate_limit_exceeded")
            let api = OpenAI.API(
                over: HTTP.Client.answered(by: OpenAI.API.served(.failing(.refused(error, .init(429)))))
            )

            await #expect(throws: OpenAI.Failure.refused(error, .init(429))) {
                _ = try await api.chat.completions.create(Self.request)
            }
            await #expect(throws: OpenAI.Failure.refused(error, .init(429))) {
                _ = try await api.chat.completions.createStream(Self.request)
            }
        }

        @Test
        func `a refusal whose body is not an error keeps its status`() async throws {
            let api = OpenAI.API(
                over: HTTP.Client.answered { _ in
                    IETF.RFC.`9110`.Message.Response(status: .init(502), content: Array("<html>".utf8).map(Byte.init(bitPattern:)))
                }
            )

            await #expect(throws: OpenAI.Failure.refused(nil, .init(502))) {
                _ = try await api.chat.completions.create(Self.request)
            }
        }

        @Test
        func `a client that throws is unreachable`() async throws {
            let api = OpenAI.API(over: HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable })

            await #expect(throws: OpenAI.Failure.unreachable) { _ = try await api.chat.completions.create(Self.request) }
        }
    }
#endif
