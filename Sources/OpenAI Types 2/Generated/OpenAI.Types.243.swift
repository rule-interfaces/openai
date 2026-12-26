public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSessionReasoningParam: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.UpdateSessionReasoningParam.Effort?

        public init(effort: OpenAI.UpdateSessionReasoningParam.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.UpdateSessionReasoningParam.Effort {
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

extension OpenAI.UpdateSessionReasoningParam {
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
