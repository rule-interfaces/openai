public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedReasoning: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.ReasoningModeEnum?
        public var effort: OpenAI.ResolvedReasoning.Effort?
        public var summary: OpenAI.ResolvedReasoning.Summary?
        public var context: OpenAI.ResolvedReasoning.Context?
        public var generateSummary: OpenAI.ResolvedReasoning.GenerateSummary?
        public var experimental: OpenAI.ExperimentalReasoning?

        public init(
            mode: OpenAI.ReasoningModeEnum? = nil,
            effort: OpenAI.ResolvedReasoning.Effort? = nil,
            summary: OpenAI.ResolvedReasoning.Summary? = nil,
            context: OpenAI.ResolvedReasoning.Context? = nil,
            generateSummary: OpenAI.ResolvedReasoning.GenerateSummary? = nil,
            experimental: OpenAI.ExperimentalReasoning? = nil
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

extension OpenAI.ResolvedReasoning.Effort {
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

extension OpenAI.ResolvedReasoning.Summary {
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

extension OpenAI.ResolvedReasoning.Context {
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

extension OpenAI.ResolvedReasoning.GenerateSummary {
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

extension OpenAI.ResolvedReasoning {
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

extension OpenAI.ResolvedReasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concise
        case detailed
        case auto
        case other(String)
    }
}

extension OpenAI.ResolvedReasoning {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentTurn
        case allTurns
        case other(String)
    }
}

extension OpenAI.ResolvedReasoning {
    public enum GenerateSummary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concise
        case detailed
        case auto
        case other(String)
    }
}
