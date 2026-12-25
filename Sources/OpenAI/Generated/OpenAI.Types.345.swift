public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReasoningItem: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var summary: [OpenAI.BetaSummaryTextContent]
        public var agent: OpenAI.BetaAgentTag?
        public var encryptedContent: String?
        public var content: [OpenAI.BetaReasoningTextContent]?
        public var status: OpenAI.BetaReasoningItem.Status?

        public init(
            type: String,
            id: String,
            summary: [OpenAI.BetaSummaryTextContent],
            agent: OpenAI.BetaAgentTag? = nil,
            encryptedContent: String? = nil,
            content: [OpenAI.BetaReasoningTextContent]? = nil,
            status: OpenAI.BetaReasoningItem.Status? = nil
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

extension OpenAI.BetaReasoningItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCompactionBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var encryptedContent: String
        public var agent: OpenAI.BetaAgentTag?
        public var createdBy: String?

        public init(type: String, id: String, encryptedContent: String, agent: OpenAI.BetaAgentTag? = nil, createdBy: String? = nil) {
            self.type = type
            self.id = id
            self.encryptedContent = encryptedContent
            self.agent = agent
            self.createdBy = createdBy
        }
    }
}
