public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum AssistantsApiResponseFormatOption: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case responseFormatJsonObject(OpenAI.ResponseFormatJsonObject)
        indirect case responseFormatJsonSchema(OpenAI.ResponseFormatJsonSchema)
        case other(JSON)
    }
}

extension OpenAI.AssistantsApiResponseFormatOption {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJsonSchema(try OpenAI.ResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .responseFormatText(try OpenAI.ResponseFormatText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .responseFormatJsonObject(try OpenAI.ResponseFormatJsonObject.coder.parse(json: json)) }
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .responseFormatText(let value): try OpenAI.ResponseFormatText.coder.json(value)
                case .responseFormatJsonObject(let value): try OpenAI.ResponseFormatJsonObject.coder.json(value)
                case .responseFormatJsonSchema(let value): try OpenAI.ResponseFormatJsonSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
