public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum InputContentParam: Hashable, Sendable, JSON.Coded {
        indirect case inputContentParamInputText(OpenAI.InputContentParamInputText)
        indirect case inputContentParamInputImage(OpenAI.InputContentParamInputImage)
        case other(JSON)
    }
}

extension OpenAI.InputContentParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputContentParamInputText(try OpenAI.InputContentParamInputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputContentParamInputImage(try OpenAI.InputContentParamInputImage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputContentParamInputText(let value): try OpenAI.InputContentParamInputText.coder.json(value)
                case .inputContentParamInputImage(let value): try OpenAI.InputContentParamInputImage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
