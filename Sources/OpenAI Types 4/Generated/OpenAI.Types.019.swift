public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum ImageEditStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case imageEditPartialImageEvent(OpenAI.ImageEditPartialImageEvent)
        indirect case imageEditCompletedEvent(OpenAI.ImageEditCompletedEvent)
        case other(JSON)
    }
}

extension OpenAI.ImageEditStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_edit.partial_image") { return .imageEditPartialImageEvent(try OpenAI.ImageEditPartialImageEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_edit.completed") { return .imageEditCompletedEvent(try OpenAI.ImageEditCompletedEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .imageEditPartialImageEvent(let value): try OpenAI.ImageEditPartialImageEvent.coder.json(value)
                case .imageEditCompletedEvent(let value): try OpenAI.ImageEditCompletedEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
