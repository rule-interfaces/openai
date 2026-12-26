public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum TextResponseFormatConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case textResponseFormatJsonSchema(OpenAI.TextResponseFormatJsonSchema)
        indirect case responseFormatJsonObject(OpenAI.ResponseFormatJsonObject)
        case other(JSON)
    }
}

extension OpenAI.TextResponseFormatConfiguration {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .textResponseFormatJsonSchema(try OpenAI.TextResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .responseFormatText(try OpenAI.ResponseFormatText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .responseFormatJsonObject(try OpenAI.ResponseFormatJsonObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseFormatText(let value): try OpenAI.ResponseFormatText.coder.json(value)
                case .textResponseFormatJsonSchema(let value): try OpenAI.TextResponseFormatJsonSchema.coder.json(value)
                case .responseFormatJsonObject(let value): try OpenAI.ResponseFormatJsonObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
