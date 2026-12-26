import JSON
import OpenAI
import Testing

extension OpenAI.ChatCompletionMessageToolCallChunk {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension OpenAI.ChatCompletionMessageToolCallChunk.Test.Unit {
    @Test
    func `a whole call cut at any point into parts joins back to itself`() throws {
        let call = OpenAI.ChatCompletionMessageToolCall(
            id: "call_1",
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

extension OpenAI.ChatCompletionMessageToolCallChunk.Test.`Edge Case` {
    @Test
    func `a call whose parts carry no id or no name does not join`() throws {
        #expect(throws: OpenAI.ChatCompletionMessageToolCallChunk.Incomplete.id) {
            try OpenAI.ChatCompletionMessageToolCallChunk.join([.init(index: 0, function: .init(name: "f"))])
        }
        #expect(throws: OpenAI.ChatCompletionMessageToolCallChunk.Incomplete.name) {
            try OpenAI.ChatCompletionMessageToolCallChunk.join([.init(index: 0, id: "call_1")])
        }
        #expect(try OpenAI.ChatCompletionMessageToolCallChunk.join([]) == [])
    }
}
