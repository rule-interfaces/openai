public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReasoning: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.BetaReasoningModeEnum?
        public var effort: OpenAI.BetaReasoning.Effort?
        public var experimental: OpenAI.BetaExperimentalReasoningParam?
        public var summary: OpenAI.BetaReasoning.Summary?
        public var context: OpenAI.BetaReasoning.Context?
        public var generateSummary: OpenAI.BetaReasoning.GenerateSummary?

        public init(
            mode: OpenAI.BetaReasoningModeEnum? = nil,
            effort: OpenAI.BetaReasoning.Effort? = nil,
            experimental: OpenAI.BetaExperimentalReasoningParam? = nil,
            summary: OpenAI.BetaReasoning.Summary? = nil,
            context: OpenAI.BetaReasoning.Context? = nil,
            generateSummary: OpenAI.BetaReasoning.GenerateSummary? = nil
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

extension OpenAI.BetaReasoning.Effort {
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

extension OpenAI.BetaReasoning.Summary {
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

extension OpenAI.BetaReasoning.Context {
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

extension OpenAI.BetaReasoning.GenerateSummary {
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

extension OpenAI.BetaReasoning {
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

extension OpenAI.BetaReasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}

extension OpenAI.BetaReasoning {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case currentTurn
        case allTurns
        case other(String)
    }
}

extension OpenAI.BetaReasoning {
    public enum GenerateSummary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}
