public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalToolsItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var role: String
        public var tools: [OpenAI.ReplayTool]
        public var id: String?

        public init(type: String, role: String, tools: [OpenAI.ReplayTool], id: String? = nil) {
            self.type = type
            self.role = role
            self.tools = tools
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningItem: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var summary: [OpenAI.SummaryTextContent]
        public var encryptedContent: String?
        public var content: [OpenAI.ReasoningTextContent]?
        public var status: OpenAI.ReasoningItem.Status?

        public init(
            type: String,
            id: String,
            summary: [OpenAI.SummaryTextContent],
            encryptedContent: String? = nil,
            content: [OpenAI.ReasoningTextContent]? = nil,
            status: OpenAI.ReasoningItem.Status? = nil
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

extension OpenAI.ReasoningItem {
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
    public struct CompactionSummaryItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var encryptedContent: String
        public var id: String?

        public init(type: String, encryptedContent: String, id: String? = nil) {
            self.type = type
            self.encryptedContent = encryptedContent
            self.id = id
        }
    }
}
