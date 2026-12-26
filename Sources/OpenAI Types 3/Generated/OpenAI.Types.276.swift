public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum InputContentResource: Hashable, Sendable, JSON.Coded {
        indirect case inputContentResourceInputText(OpenAI.InputContentResourceInputText)
        indirect case inputContentResourceInputImage(OpenAI.InputContentResourceInputImage)
        case other(JSON)
    }
}

extension OpenAI.InputContentResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputContentResourceInputText(try OpenAI.InputContentResourceInputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputContentResourceInputImage(try OpenAI.InputContentResourceInputImage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputContentResourceInputText(let value): try OpenAI.InputContentResourceInputText.coder.json(value)
                case .inputContentResourceInputImage(let value): try OpenAI.InputContentResourceInputImage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
