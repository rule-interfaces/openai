public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum ImageGenStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case imageGenPartialImageEvent(OpenAI.ImageGenPartialImageEvent)
        indirect case imageGenCompletedEvent(OpenAI.ImageGenCompletedEvent)
        case other(JSON)
    }
}

extension OpenAI.ImageGenStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_generation.partial_image") { return .imageGenPartialImageEvent(try OpenAI.ImageGenPartialImageEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation.completed") { return .imageGenCompletedEvent(try OpenAI.ImageGenCompletedEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .imageGenPartialImageEvent(let value): try OpenAI.ImageGenPartialImageEvent.coder.json(value)
                case .imageGenCompletedEvent(let value): try OpenAI.ImageGenCompletedEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
