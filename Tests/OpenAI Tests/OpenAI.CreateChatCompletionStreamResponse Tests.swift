import JSON
import OpenAI
import Testing

extension OpenAI.CreateChatCompletionStreamResponse {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension OpenAI.CreateChatCompletionStreamResponse.Test.Unit {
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
}

extension OpenAI.CreateChatCompletionStreamResponse.Test.`Edge Case` {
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
