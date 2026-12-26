public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReasoningDeadlineItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaReasoningDeadlineItemParam.TypeValue
        public var id: String
        public var deadline: String
        public var reason: OpenAI.BetaReasoningDeadlineItemParam.Reason

        public init(id: String, deadline: String, reason: OpenAI.BetaReasoningDeadlineItemParam.Reason) {
            self.id = id
            self.deadline = deadline
            self.reason = reason
            self.type = .reasoningDeadline
        }

        private init(type: OpenAI.BetaReasoningDeadlineItemParam.TypeValue, id: String, deadline: String, reason: OpenAI.BetaReasoningDeadlineItemParam.Reason) {
            self.type = type
            self.id = id
            self.deadline = deadline
            self.reason = reason
        }
    }
}

extension OpenAI.BetaReasoningDeadlineItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaReasoningDeadlineItemParam.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "activated": .activated
            case "turn_start": .turnStart
            case "updated": .updated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "activated"
        case .turnStart: "turn_start"
        case .updated: "updated"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaReasoningDeadlineItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningDeadline = "reasoning_deadline"
    }
}

extension OpenAI.BetaReasoningDeadlineItemParam {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case turnStart
        case updated
        case other(String)
    }
}
