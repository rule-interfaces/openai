public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDelegationReasoningInputParam: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.LiveDelegationReasoningInputParam.Effort?
        public var summary: OpenAI.LiveDelegationReasoningInputParam.Summary?

        public init(effort: OpenAI.LiveDelegationReasoningInputParam.Effort? = nil, summary: OpenAI.LiveDelegationReasoningInputParam.Summary? = nil) {
            self.effort = effort
            self.summary = summary
        }
    }
}

extension OpenAI.LiveDelegationReasoningInputParam.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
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
        case .other(let value): value
        }
    }
}

extension OpenAI.LiveDelegationReasoningInputParam.Summary {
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

extension OpenAI.LiveDelegationReasoningInputParam {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}

extension OpenAI.LiveDelegationReasoningInputParam {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concise
        case detailed
        case auto
        case other(String)
    }
}
