public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.ReasoningModeEnum?
        public var effort: OpenAI.Reasoning.Effort?
        public var experimental: OpenAI.ExperimentalReasoningParam?
        public var summary: OpenAI.Reasoning.Summary?
        public var context: OpenAI.Reasoning.Context?
        public var generateSummary: OpenAI.Reasoning.GenerateSummary?

        public init(
            mode: OpenAI.ReasoningModeEnum? = nil,
            effort: OpenAI.Reasoning.Effort? = nil,
            experimental: OpenAI.ExperimentalReasoningParam? = nil,
            summary: OpenAI.Reasoning.Summary? = nil,
            context: OpenAI.Reasoning.Context? = nil,
            generateSummary: OpenAI.Reasoning.GenerateSummary? = nil
        ) {
            self.mode = mode
            self.effort = effort
            self.experimental = experimental
            self.summary = summary
            self.context = context
            self.generateSummary = generateSummary
        }
    }
}

extension OpenAI.Reasoning.Effort {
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

extension OpenAI.Reasoning.Summary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension OpenAI.Reasoning.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "current_turn": .currentTurn
            case "all_turns": .allTurns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .currentTurn: "current_turn"
        case .allTurns: "all_turns"
        case .other(let value): value
        }
    }
}

extension OpenAI.Reasoning.GenerateSummary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension OpenAI.Reasoning {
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

extension OpenAI.Reasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}

extension OpenAI.Reasoning {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case currentTurn
        case allTurns
        case other(String)
    }
}

extension OpenAI.Reasoning {
    public enum GenerateSummary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}
