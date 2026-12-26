#if HTTPClient
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import OpenAI
    import OpenAI_HTTP_Client
    import OpenAI_Test_Support
    import Synchronization
    import Testing

    @Suite
    struct `OpenAI Tests` {}

    extension `OpenAI Tests` {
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

        @Test
        func `the client sends each call to OpenAI's origin with the bearer key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = OpenAI.API.served(.answering(Self.completion))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let openAI = OpenAI.API(over: try OpenAI.client(key: try OpenAI.Key("sk-test"), over: network))

            #expect(try await openAI.chat.completions.create(Self.request) == Self.completion)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.openai.com/v1/chat/completions")
            #expect(request.headers[.authorization].first?.text == "Bearer sk-test")
        }

        @Test
        func `another provider is the same interface over a client with its base, whose path replaces v1`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = OpenAI.API.served(.answering(Self.completion))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                var served = request
                served.target = IETF.RFC.`9110`.Target(unchecked: "/v1/chat/completions")
                return await fake(served)
            }
            for base in ["https://models.example.com/v1", "https://models.example.com/openai/v1/", "https://models.example.com/v1beta/openai", "https://models.example.com"] {
                let other = OpenAI.API(over: try OpenAI.client(key: try OpenAI.Key("k"), base: try IETF.RFC.`3986`.URI(base), over: network))
                _ = try await other.chat.completions.create(Self.request)
            }
            #expect(
                asked.withLock { $0.map(\.target.reference) } == [
                    "https://models.example.com/v1/chat/completions",
                    "https://models.example.com/openai/v1/chat/completions",
                    "https://models.example.com/v1beta/openai/chat/completions",
                    "https://models.example.com/chat/completions",
                ]
            )
        }

        @Test
        func `the client refuses a target that is not under v1`() async throws {
            let client = try OpenAI.client(key: try OpenAI.Key("k"), over: HTTP.Client.answered { _ in HTTP.Router.Response(status: .ok, content: []) })
            let request = HTTP.Router.Request(method: .get, target: IETF.RFC.`9110`.Target(unchecked: "/v2/models"))
            await #expect(throws: HTTP.Client.Error.malformed) { _ = try await client.send(request) }
        }
    }
#endif
