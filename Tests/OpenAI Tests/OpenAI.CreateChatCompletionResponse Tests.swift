import JSON
import OpenAI
import Testing

extension OpenAI.CreateChatCompletionResponse {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension OpenAI.CreateChatCompletionResponse.Test.Unit {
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
            type: "function",
            function: .init(name: "get_current_weather", arguments: "{\n\"location\": \"Boston, MA\"\n}")
        )
        #expect(choice.message.toolCalls == [.chatCompletionMessageToolCall(call)])
        #expect(choice.finishReason == .toolCalls)
        #expect(completion.usage?.totalTokens == 99)
    }
}

extension OpenAI.CreateChatCompletionResponse.Test.`Edge Case` {
    @Test
    func `a finish reason the description does not name is kept, and an unknown field is ignored`() throws {
        let body =
            #"{"id":"c","zz_new":{"a":[1,2]},"object":"chat.completion","created":1,"model":"m","choices":[{"index":0,"message":{"role":"assistant","content":"Hi"},"finish_reason":"eos"}]}"#
        let completion = try OpenAI.CreateChatCompletionResponse.coder.parse(body)
        #expect(completion.choices.first?.finishReason == .other("eos"))
        #expect(completion.choices.first?.message.content == "Hi")
    }
}
