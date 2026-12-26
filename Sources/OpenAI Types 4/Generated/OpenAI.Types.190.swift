public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ReasoningItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var summary: [OpenAI.SummaryTextResource]
        public var status: OpenAI.ReasoningItemResource.Status?

        public init(id: String, turnId: String, summary: [OpenAI.SummaryTextResource], status: OpenAI.ReasoningItemResource.Status? = nil) {
            self.id = id
            self.turnId = turnId
            self.summary = summary
            self.status = status
            self.type = .reasoning
        }

        private init(type: OpenAI.ReasoningItemResource.TypeValue, id: String, turnId: String, summary: [OpenAI.SummaryTextResource], status: OpenAI.ReasoningItemResource.Status?) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.summary = summary
            self.status = status
        }
    }
}

extension OpenAI.ReasoningItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ReasoningItemResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.ReasoningItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}

extension OpenAI.ReasoningItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
