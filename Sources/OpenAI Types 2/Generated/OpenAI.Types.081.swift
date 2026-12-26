public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeReasoning: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.RealtimeReasoning.Effort?

        public init(effort: OpenAI.RealtimeReasoning.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.RealtimeReasoning.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension OpenAI.RealtimeReasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}
