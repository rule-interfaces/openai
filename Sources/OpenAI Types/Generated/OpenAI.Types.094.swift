public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseConfigurationUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.ResponseConfigurationUpdate.TypeValue
        public var reasoning: OpenAI.ResponseConfigurationUpdate.Reasoning?
        public var text: OpenAI.ResponseConfigurationUpdate.Text?
        public var tools: OpenAI.ConfigurationToolUpdate?

        public init(id: String, reasoning: OpenAI.ResponseConfigurationUpdate.Reasoning? = nil, text: OpenAI.ResponseConfigurationUpdate.Text? = nil, tools: OpenAI.ConfigurationToolUpdate? = nil) {
            self.id = id
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
            self.type = .configurationUpdate
        }

        private init(
            id: String,
            type: OpenAI.ResponseConfigurationUpdate.TypeValue,
            reasoning: OpenAI.ResponseConfigurationUpdate.Reasoning?,
            text: OpenAI.ResponseConfigurationUpdate.Text?,
            tools: OpenAI.ConfigurationToolUpdate?
        ) {
            self.id = id
            self.type = type
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
        }
    }
}

extension OpenAI.ResponseConfigurationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseConfigurationUpdate.Reasoning.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension OpenAI.ResponseConfigurationUpdate.Reasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension OpenAI.ResponseConfigurationUpdate.Text.Format {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .textResponseFormatJsonSchema(try OpenAI.TextResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .responseFormatText(try OpenAI.ResponseFormatText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseFormatText(let value): try OpenAI.ResponseFormatText.coder.json(value)
                case .textResponseFormatJsonSchema(let value): try OpenAI.TextResponseFormatJsonSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ResponseConfigurationUpdate.Text {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case textResponseFormatJsonSchema(OpenAI.TextResponseFormatJsonSchema)
        case other(JSON)
    }
}

extension OpenAI.ResponseConfigurationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configurationUpdate = "configuration_update"
    }
}

extension OpenAI.ResponseConfigurationUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenAI.ExperimentalReasoning?
        public var effort: OpenAI.ResponseConfigurationUpdate.Reasoning.Effort?

        public init(experimental: OpenAI.ExperimentalReasoning? = nil, effort: OpenAI.ResponseConfigurationUpdate.Reasoning.Effort? = nil) {
            self.experimental = experimental
            self.effort = effort
        }
    }
}

extension OpenAI.ResponseConfigurationUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.ResponseConfigurationUpdate.Text.Format

        public init(format: OpenAI.ResponseConfigurationUpdate.Text.Format) {
            self.format = format
        }
    }
}
