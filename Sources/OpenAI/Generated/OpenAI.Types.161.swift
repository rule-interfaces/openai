public import JSON
public import JSON_Macros

extension OpenAI {
    public enum AgentEnvironmentParam: Hashable, Sendable, JSON.Coded {
        indirect case agentEnvironmentParamNone(OpenAI.AgentEnvironmentParamNone)
        indirect case agentEnvironmentParamOpenaiHosted(OpenAI.AgentEnvironmentParamOpenaiHosted)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("none") { return .agentEnvironmentParamNone(try OpenAI.AgentEnvironmentParamNone.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("openai_hosted") { return .agentEnvironmentParamOpenaiHosted(try OpenAI.AgentEnvironmentParamOpenaiHosted.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .agentEnvironmentParamNone(let value): try OpenAI.AgentEnvironmentParamNone.coder.json(value)
                    case .agentEnvironmentParamOpenaiHosted(let value): try OpenAI.AgentEnvironmentParamOpenaiHosted.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalConfigParam: Hashable, Sendable, JSON.Coded {
        public var timeAwareness: Bool?

        public init(timeAwareness: Bool? = nil) {
            self.timeAwareness = timeAwareness
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningParam: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.ReasoningParam.Effort?
        public var summary: OpenAI.ReasoningParam.Summary?

        public init(effort: OpenAI.ReasoningParam.Effort? = nil, summary: OpenAI.ReasoningParam.Summary? = nil) {
            self.effort = effort
            self.summary = summary
        }
    }
}

extension OpenAI.ReasoningParam {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case persistent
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
                case "persistent": .persistent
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
            case .persistent: "persistent"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ReasoningParam {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case concise
        case detailed
        case auto
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "concise": .concise
                case "detailed": .detailed
                case "auto": .auto
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .concise: "concise"
            case .detailed: "detailed"
            case .auto: "auto"
            case .other(let value): value
            }
        }
    }
}
