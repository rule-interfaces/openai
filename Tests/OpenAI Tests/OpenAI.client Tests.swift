#if HTTPClient
    import Byte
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

    extension OpenAI.Failure {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension OpenAI.Failure.Test.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `the client sends each call to OpenAI's origin with the bearer key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = OpenAI.API.served(.answering(OpenAI.API.completion))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let openAI = OpenAI.API(over: try OpenAI.client(key: try OpenAI.Key("sk-test"), over: network))

            #expect(try await openAI.chat.completions.create(OpenAI.API.request) == OpenAI.API.completion)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.openai.com/v1/chat/completions")
            #expect(request.headers[.authorization].first?.text == "Bearer sk-test")
        }

        @Test(.timeLimit(.minutes(1)))
        func `another provider is the same interface over a client with its base, whose path replaces v1`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = OpenAI.API.served(.answering(OpenAI.API.completion))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                var served = request
                served.target = IETF.RFC.`9110`.Target(unchecked: "/v1/chat/completions")
                return await fake(served)
            }
            for base in ["https://models.example.com/v1", "https://models.example.com/openai/v1/", "https://models.example.com/v1beta/openai", "https://models.example.com"] {
                let other = OpenAI.API(over: try OpenAI.client(key: try OpenAI.Key("k"), base: try IETF.RFC.`3986`.URI(base), over: network))
                _ = try await other.chat.completions.create(OpenAI.API.request)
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
        func `a key refuses empty text and shows no secret in its descriptions or dump`() throws {
            #expect(throws: OpenAI.Key.Error.empty) { _ = try OpenAI.Key("") }
            let key = try OpenAI.Key("sk-secret-123")
            var dump = ""
            Swift.dump(key, to: &dump)
            #expect(!key.description.contains("sk-secret-123"))
            #expect(!key.debugDescription.contains("sk-secret-123"))
            #expect(!"\(key)".contains("sk-secret-123"))
            #expect(!String(reflecting: key).contains("sk-secret-123"))
            #expect(!dump.contains("sk-secret-123"))
        }

        @Test(.timeLimit(.minutes(1)))
        func `the client refuses a target that is not under v1`() async throws {
            let client = try OpenAI.client(key: try OpenAI.Key("k"), over: HTTP.Client.answered { _ in HTTP.Router.Response(status: .ok, content: []) })
            let request = HTTP.Router.Request(method: .get, target: IETF.RFC.`9110`.Target(unchecked: "/v2/models"))
            await #expect(throws: HTTP.Client.Error.malformed) { _ = try await client.send(request) }
        }
    }
#endif
