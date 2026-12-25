public import JSON
public import JSON_Macros

extension OpenAI {
    public enum TextFormatResource: Hashable, Sendable, JSON.Coded {
        indirect case textFormatResourceText(OpenAI.TextFormatResourceText)
        indirect case textFormatResourceJsonSchema(OpenAI.TextFormatResourceJsonSchema)
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceFunction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var parameters: JSON
        public var deferLoading: Bool
        public var async: Bool?

        public init(type: String, name: String, description: String, parameters: JSON, deferLoading: Bool, async: Bool? = nil) {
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
    public struct PersistedAgentToolResourceToolSearch: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var enabled: Bool

        public init(type: String, enabled: Bool) {
            self.type = type
            self.enabled = enabled
        }
    }
}
