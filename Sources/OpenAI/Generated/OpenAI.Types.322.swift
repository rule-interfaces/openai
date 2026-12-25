public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningResource: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.ReasoningResource.Effort?
        public var summary: OpenAI.ReasoningResource.Summary?

        public init(effort: OpenAI.ReasoningResource.Effort? = nil, summary: OpenAI.ReasoningResource.Summary? = nil) {
            self.effort = effort
            self.summary = summary
        }
    }
}

extension OpenAI.ReasoningResource {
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

extension OpenAI.ReasoningResource {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResource: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.TextFormatResource
        public var verbosity: OpenAI.TextResource.Verbosity

        public init(format: OpenAI.TextFormatResource, verbosity: OpenAI.TextResource.Verbosity) {
            self.format = format
            self.verbosity = verbosity
        }
    }
}

extension OpenAI.TextResource {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}
