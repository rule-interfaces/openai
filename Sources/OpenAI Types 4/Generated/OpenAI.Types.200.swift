public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum TextFormatResource: Hashable, Sendable, JSON.Coded {
        indirect case textFormatResourceText(OpenAI.TextFormatResourceText)
        indirect case textFormatResourceJsonSchema(OpenAI.TextFormatResourceJsonSchema)
        case other(JSON)
    }
}

extension OpenAI.TextFormatResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .textFormatResourceJsonSchema(try OpenAI.TextFormatResourceJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textFormatResourceText(try OpenAI.TextFormatResourceText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textFormatResourceText(let value): try OpenAI.TextFormatResourceText.coder.json(value)
                case .textFormatResourceJsonSchema(let value): try OpenAI.TextFormatResourceJsonSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
