import OpenAI
import Testing

extension OpenAI.API.Chat.Completions.Call {
    @Suite struct Test {
        @Suite struct Integration {}
    }
}

extension OpenAI.API.Chat.Completions.Call.Test {
    struct Server: HTTP.Transport {
        struct Silent: Swift.Error {}

        func send(_ request: HTTP.Router.Request) async throws(Silent) -> HTTP.Router.Response {
            guard request.method == .post, request.target.reference == "/v1/chat/completions" else { throw Silent() }
            return .init(
                status: .ok,
                headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "application/json"))],
                content: [Byte](utf8: Reference.Default.response)
            )
        }

        func stream(_ request: HTTP.Router.Request) async throws(Silent) -> HTTP.Message.Response<AsyncStream<[Byte]>> {
            throw Silent()
        }
    }
}

extension OpenAI.API.Chat.Completions.Call.Test.Integration {
    @Test(.timeLimit(.minutes(1)))
    func `a user who imports OpenAI alone names a call, keeps it in a set, and makes it`() async throws {
        let request = OpenAI.API.Chat.Completions.Request.Create(
            messages: [.chatCompletionRequestUserMessage(.init(content: .text("Hello!")))],
            model: .text("gpt-test")
        )
        let call: OpenAI.API.Chat.Completions.Call = .create(request)
        let calls: Set<OpenAI.API.Chat.Completions.Call> = [call, .create(request), .createStream(request)]
        #expect(calls.count == 2)

        let openai = OpenAI.Path(OpenAI.API(over: OpenAI.API.Chat.Completions.Call.Test.Server()))
        let answer = try await openai.chat.completions.create(messages: request.messages, model: request.model)
        #expect(answer.choices.first?.finishReason == .stop)
        #expect(answer.choices.first?.message.content?.isEmpty == false)
    }
}
