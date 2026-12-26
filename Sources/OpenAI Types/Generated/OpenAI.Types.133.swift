public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseConfigurationUpdateItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseConfigurationUpdateItemParam.TypeValue
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var reasoning: OpenAI.BetaResponseConfigurationUpdateItemParam.Reasoning?
        public var text: OpenAI.BetaResponseConfigurationUpdateItemParam.Text?
        public var tools: OpenAI.BetaConfigurationToolUpdate?

        public init(
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            reasoning: OpenAI.BetaResponseConfigurationUpdateItemParam.Reasoning? = nil,
            text: OpenAI.BetaResponseConfigurationUpdateItemParam.Text? = nil,
            tools: OpenAI.BetaConfigurationToolUpdate? = nil
        ) {
            self.agent = agent
            self.id = id
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
            self.type = .configurationUpdate
        }

        private init(
            type: OpenAI.BetaResponseConfigurationUpdateItemParam.TypeValue,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            reasoning: OpenAI.BetaResponseConfigurationUpdateItemParam.Reasoning?,
            text: OpenAI.BetaResponseConfigurationUpdateItemParam.Text?,
            tools: OpenAI.BetaConfigurationToolUpdate?
        ) {
            self.type = type
            self.agent = agent
            self.id = id
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
        }
    }
}

extension OpenAI.BetaResponseConfigurationUpdateItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseConfigurationUpdateItemParam.Reasoning.Effort {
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

extension OpenAI.BetaResponseConfigurationUpdateItemParam.Reasoning {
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

extension OpenAI.BetaResponseConfigurationUpdateItemParam.Text.Format {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .betaTextResponseFormatJsonSchema(try OpenAI.BetaTextResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .betaResponseFormatText(try OpenAI.BetaResponseFormatText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaResponseFormatText(let value): try OpenAI.BetaResponseFormatText.coder.json(value)
                case .betaTextResponseFormatJsonSchema(let value): try OpenAI.BetaTextResponseFormatJsonSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaResponseConfigurationUpdateItemParam.Text {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case betaResponseFormatText(OpenAI.BetaResponseFormatText)
        indirect case betaTextResponseFormatJsonSchema(OpenAI.BetaTextResponseFormatJsonSchema)
        case other(JSON)
    }
}

extension OpenAI.BetaResponseConfigurationUpdateItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configurationUpdate = "configuration_update"
    }
}

extension OpenAI.BetaResponseConfigurationUpdateItemParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenAI.BetaExperimentalReasoningParam?
        public var effort: OpenAI.BetaResponseConfigurationUpdateItemParam.Reasoning.Effort?

        public init(experimental: OpenAI.BetaExperimentalReasoningParam? = nil, effort: OpenAI.BetaResponseConfigurationUpdateItemParam.Reasoning.Effort? = nil) {
            self.experimental = experimental
            self.effort = effort
        }
    }
}

extension OpenAI.BetaResponseConfigurationUpdateItemParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.BetaResponseConfigurationUpdateItemParam.Text.Format

        public init(format: OpenAI.BetaResponseConfigurationUpdateItemParam.Text.Format) {
            self.format = format
        }
    }
}
