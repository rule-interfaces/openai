public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReasoningItem: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaReasoningItem.TypeValue
        public var id: String
        public var summary: [OpenAI.BetaSummaryTextContent]
        public var agent: OpenAI.BetaAgentTag?
        public var encryptedContent: String?
        public var content: [OpenAI.BetaReasoningTextContent]?
        public var status: OpenAI.BetaReasoningItem.Status?

        public init(
            id: String,
            summary: [OpenAI.BetaSummaryTextContent],
            agent: OpenAI.BetaAgentTag? = nil,
            encryptedContent: String? = nil,
            content: [OpenAI.BetaReasoningTextContent]? = nil,
            status: OpenAI.BetaReasoningItem.Status? = nil
        ) {
            self.id = id
            self.summary = summary
            self.agent = agent
            self.encryptedContent = encryptedContent
            self.content = content
            self.status = status
            self.type = .reasoning
        }

        private init(
            type: OpenAI.BetaReasoningItem.TypeValue,
            id: String,
            summary: [OpenAI.BetaSummaryTextContent],
            agent: OpenAI.BetaAgentTag?,
            encryptedContent: String?,
            content: [OpenAI.BetaReasoningTextContent]?,
            status: OpenAI.BetaReasoningItem.Status?
        ) {
            self.type = type
            self.id = id
            self.summary = summary
            self.agent = agent
            self.encryptedContent = encryptedContent
            self.content = content
            self.status = status
        }
    }
}

extension OpenAI.BetaReasoningItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaReasoningItem.Status {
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

extension OpenAI.BetaReasoningItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}

extension OpenAI.BetaReasoningItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
