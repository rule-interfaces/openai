public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum TextFormatParam: Hashable, Sendable, JSON.Coded {
        indirect case textFormatParamText(OpenAI.TextFormatParamText)
        indirect case textFormatParamJsonSchema(OpenAI.TextFormatParamJsonSchema)
        case other(JSON)
    }
}

extension OpenAI.TextFormatParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .textFormatParamJsonSchema(try OpenAI.TextFormatParamJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textFormatParamText(try OpenAI.TextFormatParamText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textFormatParamText(let value): try OpenAI.TextFormatParamText.coder.json(value)
                case .textFormatParamJsonSchema(let value): try OpenAI.TextFormatParamJsonSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
