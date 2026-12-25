public import JSON
public import JSON_Macros

extension OpenAI {
    public enum BetaToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        indirect case betaDirectToolCallCallerParam(OpenAI.BetaDirectToolCallCallerParam)
        indirect case betaProgramToolCallCallerParam(OpenAI.BetaProgramToolCallCallerParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("program") { return .betaProgramToolCallCallerParam(try OpenAI.BetaProgramToolCallCallerParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("direct") { return .betaDirectToolCallCallerParam(try OpenAI.BetaDirectToolCallCallerParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaDirectToolCallCallerParam(let value): try OpenAI.BetaDirectToolCallCallerParam.coder.json(value)
                    case .betaProgramToolCallCallerParam(let value): try OpenAI.BetaProgramToolCallCallerParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum BetaTextResponseFormatConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case betaResponseFormatText(OpenAI.BetaResponseFormatText)
        indirect case betaTextResponseFormatJsonSchema(OpenAI.BetaTextResponseFormatJsonSchema)
        indirect case betaResponseFormatJsonObject(OpenAI.BetaResponseFormatJsonObject)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("json_schema") { return .betaTextResponseFormatJsonSchema(try OpenAI.BetaTextResponseFormatJsonSchema.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .betaResponseFormatText(try OpenAI.BetaResponseFormatText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("json_object") { return .betaResponseFormatJsonObject(try OpenAI.BetaResponseFormatJsonObject.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaResponseFormatText(let value): try OpenAI.BetaResponseFormatText.coder.json(value)
                    case .betaTextResponseFormatJsonSchema(let value): try OpenAI.BetaTextResponseFormatJsonSchema.coder.json(value)
                    case .betaResponseFormatJsonObject(let value): try OpenAI.BetaResponseFormatJsonObject.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaConversationParam2: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
