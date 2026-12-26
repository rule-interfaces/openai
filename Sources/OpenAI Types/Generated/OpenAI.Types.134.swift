public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseConfigurationUpdateItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseConfigurationUpdateItemParam.TypeValue
        public var id: String?
        public var reasoning: OpenAI.ResponseConfigurationUpdateItemParam.Reasoning?
        public var text: OpenAI.ResponseConfigurationUpdateItemParam.Text?
        public var tools: OpenAI.ConfigurationToolUpdate?

        public init(
            id: String? = nil,
            reasoning: OpenAI.ResponseConfigurationUpdateItemParam.Reasoning? = nil,
            text: OpenAI.ResponseConfigurationUpdateItemParam.Text? = nil,
            tools: OpenAI.ConfigurationToolUpdate? = nil
        ) {
            self.id = id
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
            self.type = .configurationUpdate
        }

        private init(
            type: OpenAI.ResponseConfigurationUpdateItemParam.TypeValue,
            id: String?,
            reasoning: OpenAI.ResponseConfigurationUpdateItemParam.Reasoning?,
            text: OpenAI.ResponseConfigurationUpdateItemParam.Text?,
            tools: OpenAI.ConfigurationToolUpdate?
        ) {
            self.type = type
            self.id = id
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
        }
    }
}

extension OpenAI.ResponseConfigurationUpdateItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseConfigurationUpdateItemParam.Reasoning.Effort {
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

extension OpenAI.ResponseConfigurationUpdateItemParam.Reasoning {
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

extension OpenAI.ResponseConfigurationUpdateItemParam.Text.Format {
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

extension OpenAI.ResponseConfigurationUpdateItemParam.Text {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case textResponseFormatJsonSchema(OpenAI.TextResponseFormatJsonSchema)
        case other(JSON)
    }
}

extension OpenAI.ResponseConfigurationUpdateItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configurationUpdate = "configuration_update"
    }
}

extension OpenAI.ResponseConfigurationUpdateItemParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenAI.ExperimentalReasoningParam?
        public var effort: OpenAI.ResponseConfigurationUpdateItemParam.Reasoning.Effort?

        public init(experimental: OpenAI.ExperimentalReasoningParam? = nil, effort: OpenAI.ResponseConfigurationUpdateItemParam.Reasoning.Effort? = nil) {
            self.experimental = experimental
            self.effort = effort
        }
    }
}

extension OpenAI.ResponseConfigurationUpdateItemParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.ResponseConfigurationUpdateItemParam.Text.Format

        public init(format: OpenAI.ResponseConfigurationUpdateItemParam.Text.Format) {
            self.format = format
        }
    }
}
