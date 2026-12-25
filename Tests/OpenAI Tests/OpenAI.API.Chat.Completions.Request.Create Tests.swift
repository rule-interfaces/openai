import JSON
import OpenAI
import Testing

extension OpenAI.API.Chat.Completions.Request.Create {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension OpenAI.API.Chat.Completions.Request.Create.Test.Unit {
    @Test(arguments: [
        Reference.Default.request, Reference.Streaming.request, Reference.Functions.request, Reference.Image.request,
        Reference.Logprobs.request,
    ])
    func `every reference request decodes, and encodes back to the same JSON`(example: String) throws {
        let request = try OpenAI.API.Chat.Completions.Request.Create.coder.parse(example)
        #expect(try known(written(request)) == known(example))
    }

    @Test
    func `the reference's default request is a developer and a user message`() throws {
        let expected = OpenAI.API.Chat.Completions.Request.Create(
            messages: [
                .chatCompletionRequestDeveloperMessage(
                    .init(content: .text("You are a helpful assistant."), role: "developer")
                ),
                .chatCompletionRequestUserMessage(.init(content: .text("Hello!"), role: "user")),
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
}

extension OpenAI.API.Chat.Completions.Request.Create.Test.`Edge Case` {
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
}
