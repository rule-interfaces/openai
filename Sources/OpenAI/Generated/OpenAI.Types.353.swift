public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseConfigurationUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var agent: OpenAI.BetaAgentTag?
        public var reasoning: OpenAI.BetaResponseConfigurationUpdate.Reasoning?
        public var text: OpenAI.BetaResponseConfigurationUpdate.Text?
        public var tools: OpenAI.BetaConfigurationToolUpdate?

        public init(
            id: String,
            type: String,
            agent: OpenAI.BetaAgentTag? = nil,
            reasoning: OpenAI.BetaResponseConfigurationUpdate.Reasoning? = nil,
            text: OpenAI.BetaResponseConfigurationUpdate.Text? = nil,
            tools: OpenAI.BetaConfigurationToolUpdate? = nil
        ) {
            self.id = id
            self.type = type
            self.agent = agent
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
        }
    }
}

extension OpenAI.BetaResponseConfigurationUpdate.Reasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI.BetaResponseConfigurationUpdate.Text {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case betaResponseFormatText(OpenAI.BetaResponseFormatText)
        indirect case betaTextResponseFormatJsonSchema(OpenAI.BetaTextResponseFormatJsonSchema)
        case other(JSON)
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
}

extension OpenAI.BetaResponseConfigurationUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenAI.BetaExperimentalReasoning?
        public var effort: OpenAI.BetaResponseConfigurationUpdate.Reasoning.Effort?

        public init(experimental: OpenAI.BetaExperimentalReasoning? = nil, effort: OpenAI.BetaResponseConfigurationUpdate.Reasoning.Effort? = nil) {
            self.experimental = experimental
            self.effort = effort
        }
    }
}

extension OpenAI.BetaResponseConfigurationUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.BetaResponseConfigurationUpdate.Text.Format

        public init(format: OpenAI.BetaResponseConfigurationUpdate.Text.Format) {
            self.format = format
        }
    }
}
