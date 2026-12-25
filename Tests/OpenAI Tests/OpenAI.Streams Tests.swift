import JSON
import OpenAI
import Testing

extension OpenAI.Streams {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension OpenAI.Streams.Test.Unit {
    @Test
    func `the reference stream's events decode to three chunks and the end`() throws {
        var events: [OpenAI.Streams.Event] = []
        for data in Reference.Streaming.events { events.append(try .init(data: data)) }

        let deltas = events.map { event -> OpenAI.ChatCompletionStreamResponseDelta? in
            guard case .chunk(let chunk) = event else { return nil }
            return chunk.choices.first?.delta
        }
        #expect(deltas == [.init(content: "", role: .assistant), .init(content: "Hello"), .init(), nil])
        #expect(events.last == .done)
    }

    @Test(
        arguments: Reference.Streaming.events.dropLast() + [
            #"{"id":"chatcmpl-1","object":"chat.completion.chunk","created":1,"model":"m","choices":[{"index":0,"delta":{"role":"assistant","tool_calls":[{"index":0,"id":"call_abc123","type":"function","function":{"name":"get_current_weather","arguments":""}},{"index":1,"function":{"arguments":"{}"}}]},"finish_reason":null}]}"#,
            #"{"id":"chatcmpl-1","object":"chat.completion.chunk","created":1,"model":"m","choices":[],"usage":{"prompt_tokens":19,"completion_tokens":10,"total_tokens":29}}"#,
        ]
    )
    func `a chunk encodes back to the same JSON`(data: String) throws {
        #expect(try known(OpenAI.Streams.Event(data: data).data()) == known(data))
    }

    @Test
    func `the end of the stream is the data [DONE]`() throws {
        #expect(try OpenAI.Streams.Event(data: "[DONE]") == .done)
        #expect(try OpenAI.Streams.Event.done.data() == "[DONE]")
    }

    @Test
    func `a whole call cut at any point into parts joins back to itself`() throws {
        let call = OpenAI.ChatCompletionMessageToolCall(
            id: "call_1",
            type: "function",
            function: .init(name: "lookup", arguments: #"{"q":"søk 🔎","n":3}"#)
        )
        let arguments = Array(call.function.arguments)
        for cut in arguments.indices + [arguments.endIndex] {
            let parts: [OpenAI.ChatCompletionMessageToolCallChunk] = [
                .init(index: 0, id: call.id, function: .init(name: "lookup", arguments: String(arguments[..<cut]))),
                .init(index: 0, function: .init(arguments: String(arguments[cut...]))),
            ]
            #expect(try OpenAI.ChatCompletionMessageToolCallChunk.join(parts) == [call])
        }
    }

    @Test
    func `the parts of two calls are told apart by their index`() throws {
        let calls = try OpenAI.ChatCompletionMessageToolCallChunk.join([
            .init(index: 1, id: "b", function: .init(name: "g", arguments: "{")),
            .init(index: 0, id: "a", function: .init(name: "f", arguments: "[")),
            .init(index: 1, function: .init(arguments: "}")),
            .init(index: 0, function: .init(arguments: "]")),
        ])
        #expect(calls.map(\.id) == ["a", "b"])
        #expect(calls.map(\.function.arguments) == ["[]", "{}"])
    }
}

extension OpenAI.Streams.Test.`Edge Case` {
    @Test
    func `a call whose parts carry no id or no name does not join`() throws {
        #expect(throws: OpenAI.Streams.Incomplete.id) {
            try OpenAI.ChatCompletionMessageToolCallChunk.join([.init(index: 0, function: .init(name: "f"))])
        }
        #expect(throws: OpenAI.Streams.Incomplete.name) {
            try OpenAI.ChatCompletionMessageToolCallChunk.join([.init(index: 0, id: "call_1")])
        }
        #expect(try OpenAI.ChatCompletionMessageToolCallChunk.join([]) == [])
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
        #expect(throws: JSON.Error.self) { try OpenAI.Streams.Event(data: "{") }
    }
}
