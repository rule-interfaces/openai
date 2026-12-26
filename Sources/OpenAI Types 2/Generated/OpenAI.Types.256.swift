public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDeadline: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ReasoningDeadline.TypeValue
        public var id: String
        public var deadline: String
        public var reason: OpenAI.ReasoningDeadline.Reason

        public init(id: String, deadline: String, reason: OpenAI.ReasoningDeadline.Reason) {
            self.id = id
            self.deadline = deadline
            self.reason = reason
            self.type = .reasoningDeadline
        }

        private init(type: OpenAI.ReasoningDeadline.TypeValue, id: String, deadline: String, reason: OpenAI.ReasoningDeadline.Reason) {
            self.type = type
            self.id = id
            self.deadline = deadline
            self.reason = reason
        }
    }
}

extension OpenAI.ReasoningDeadline.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ReasoningDeadline.Reason {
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

extension OpenAI.ReasoningDeadline {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningDeadline = "reasoning_deadline"
    }
}

extension OpenAI.ReasoningDeadline {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case turnStart
        case updated
        case other(String)
    }
}
