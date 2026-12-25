public import JSON

extension OpenAI {
    public enum InputContentParam: Hashable, Sendable, JSON.Coded {
        indirect case inputContentParamInputText(OpenAI.InputContentParamInputText)
        indirect case inputContentParamInputImage(OpenAI.InputContentParamInputImage)
        case other(JSON)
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
}

extension OpenAI {
    public enum MessageContentResource: Hashable, Sendable, JSON.Coded {
        indirect case messageContentResourceInputText(OpenAI.MessageContentResourceInputText)
        indirect case messageContentResourceInputImage(OpenAI.MessageContentResourceInputImage)
        indirect case messageContentResourceOutputText(OpenAI.MessageContentResourceOutputText)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .messageContentResourceInputText(try OpenAI.MessageContentResourceInputText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .messageContentResourceInputImage(try OpenAI.MessageContentResourceInputImage.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("output_text") { return .messageContentResourceOutputText(try OpenAI.MessageContentResourceOutputText.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .messageContentResourceInputText(let value): try OpenAI.MessageContentResourceInputText.coder.json(value)
                    case .messageContentResourceInputImage(let value): try OpenAI.MessageContentResourceInputImage.coder.json(value)
                    case .messageContentResourceOutputText(let value): try OpenAI.MessageContentResourceOutputText.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
