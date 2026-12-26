public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningItem: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ReasoningItem.TypeValue
        public var id: String
        public var summary: [OpenAI.SummaryTextContent]
        public var encryptedContent: String?
        public var content: [OpenAI.ReasoningTextContent]?
        public var status: OpenAI.ReasoningItem.Status?

        public init(id: String, summary: [OpenAI.SummaryTextContent], encryptedContent: String? = nil, content: [OpenAI.ReasoningTextContent]? = nil, status: OpenAI.ReasoningItem.Status? = nil) {
            self.id = id
            self.summary = summary
            self.encryptedContent = encryptedContent
            self.content = content
            self.status = status
            self.type = .reasoning
        }

        private init(
            type: OpenAI.ReasoningItem.TypeValue,
            id: String,
            summary: [OpenAI.SummaryTextContent],
            encryptedContent: String?,
            content: [OpenAI.ReasoningTextContent]?,
            status: OpenAI.ReasoningItem.Status?
        ) {
            self.type = type
            self.id = id
            self.summary = summary
            self.encryptedContent = encryptedContent
            self.content = content
            self.status = status
        }
    }
}

extension OpenAI.ReasoningItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ReasoningItem.Status {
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

extension OpenAI.ReasoningItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}

extension OpenAI.ReasoningItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
