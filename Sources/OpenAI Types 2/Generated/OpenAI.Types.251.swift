public import JSON
public import JSON_Macros
public import OpenAI_Types_1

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

extension OpenAI.ReasoningResource.Effort {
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
        case .persistent: "persistent"
        case .other(let value): value
        }
    }
}

extension OpenAI.ReasoningResource.Summary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "concise": .concise
            case "detailed": .detailed
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .concise: "concise"
        case .detailed: "detailed"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAI.ReasoningResource {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case persistent
        case other(String)
    }
}

extension OpenAI.ReasoningResource {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concise
        case detailed
        case auto
        case other(String)
    }
}
