public import JSON
public import WHATWG_HTML
public import WHATWG_HTML_Server_Sent_Events

extension OpenAI.Streams {
    public enum Event: Sendable, Hashable {
        case chunk(OpenAI.CreateChatCompletionStreamResponse)

        case done
    }
}

extension OpenAI.Streams.Event {
    public static let end = "[DONE]"

    public init(data: String) throws(JSON.Error) {
        self = data == Self.end ? .done : .chunk(try OpenAI.CreateChatCompletionStreamResponse.coder.parse(data))
    }

    public func data() throws(JSON.Error) -> String {
        switch self {
        case .chunk(let chunk):
            var text: [UInt8] = []
            try OpenAI.CreateChatCompletionStreamResponse.coder.serialize(chunk, into: &text)
            return String(decoding: text, as: UTF8.self)

        case .done: return Self.end
        }
    }

    public func event() throws(JSON.Error) -> WHATWG.HTML.Event.Stream.Event {
        WHATWG.HTML.Event.Stream.Event(data: try data())
    }
}
