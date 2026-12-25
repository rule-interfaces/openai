public import JSON
public import JSON_Macros

extension OpenAI {
    public enum TextFormatParam: Hashable, Sendable, JSON.Coded {
        indirect case textFormatParamText(OpenAI.TextFormatParamText)
        indirect case textFormatParamJsonSchema(OpenAI.TextFormatParamJsonSchema)
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamFunction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var parameters: JSON
        public var deferLoading: Bool?
        public var async: Bool?

        public init(type: String, name: String, description: String, parameters: JSON, deferLoading: Bool? = nil, async: Bool? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
            self.deferLoading = deferLoading
            self.async = async
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamToolSearch: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var enabled: Bool?

        public init(type: String, enabled: Bool? = nil) {
            self.type = type
            self.enabled = enabled
        }
    }
}
