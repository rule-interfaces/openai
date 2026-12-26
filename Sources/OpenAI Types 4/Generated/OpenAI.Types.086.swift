public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResolvedReasoning: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.BetaReasoningModeEnum?
        public var effort: OpenAI.BetaResolvedReasoning.Effort?
        public var summary: OpenAI.BetaResolvedReasoning.Summary?
        public var context: OpenAI.BetaResolvedReasoning.Context?
        public var generateSummary: OpenAI.BetaResolvedReasoning.GenerateSummary?
        public var experimental: OpenAI.BetaExperimentalReasoning?

        public init(
            mode: OpenAI.BetaReasoningModeEnum? = nil,
            effort: OpenAI.BetaResolvedReasoning.Effort? = nil,
            summary: OpenAI.BetaResolvedReasoning.Summary? = nil,
            context: OpenAI.BetaResolvedReasoning.Context? = nil,
            generateSummary: OpenAI.BetaResolvedReasoning.GenerateSummary? = nil,
            experimental: OpenAI.BetaExperimentalReasoning? = nil
        ) {
            self.mode = mode
            self.effort = effort
            self.summary = summary
            self.context = context
            self.generateSummary = generateSummary
            self.experimental = experimental
        }
    }
}

extension OpenAI.BetaResolvedReasoning.Effort {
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

extension OpenAI.BetaResolvedReasoning.Summary {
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

extension OpenAI.BetaResolvedReasoning.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "current_turn": .currentTurn
            case "all_turns": .allTurns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentTurn: "current_turn"
        case .allTurns: "all_turns"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaResolvedReasoning.GenerateSummary {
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

extension OpenAI.BetaResolvedReasoning {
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

extension OpenAI.BetaResolvedReasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concise
        case detailed
        case auto
        case other(String)
    }
}

extension OpenAI.BetaResolvedReasoning {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentTurn
        case allTurns
        case other(String)
    }
}

extension OpenAI.BetaResolvedReasoning {
    public enum GenerateSummary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concise
        case detailed
        case auto
        case other(String)
    }
}
