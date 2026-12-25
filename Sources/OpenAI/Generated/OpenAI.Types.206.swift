public import JSON
public import JSON_Macros

extension OpenAI {
    public enum ToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        indirect case directToolCallCallerParam(OpenAI.DirectToolCallCallerParam)
        indirect case programToolCallCallerParam(OpenAI.ProgramToolCallCallerParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("program") { return .programToolCallCallerParam(try OpenAI.ProgramToolCallCallerParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("direct") { return .directToolCallCallerParam(try OpenAI.DirectToolCallCallerParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .directToolCallCallerParam(let value): try OpenAI.DirectToolCallCallerParam.coder.json(value)
                    case .programToolCallCallerParam(let value): try OpenAI.ProgramToolCallCallerParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum TextResponseFormatConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case textResponseFormatJsonSchema(OpenAI.TextResponseFormatJsonSchema)
        indirect case responseFormatJsonObject(OpenAI.ResponseFormatJsonObject)
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationParam2: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
