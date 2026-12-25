public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalJsonlFileIdSource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String

        public init(type: String, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalItem: Hashable, Sendable, JSON.Coded {
        public var role: OpenAI.EvalItem.Role
        public var content: OpenAI.EvalItemContent
        public var type: String?

        public init(role: OpenAI.EvalItem.Role, content: OpenAI.EvalItemContent, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI.EvalItem {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case assistant
        case system
        case developer
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "assistant": .assistant
                case "system": .system
                case "developer": .developer
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .assistant: "assistant"
            case .system: "system"
            case .developer: "developer"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalStoredCompletionsSource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: [String: String]?
        public var model: String?
        public var createdAfter: Int64?
        public var createdBefore: Int64?
        public var limit: Int64?

        public init(type: String, metadata: [String: String]? = nil, model: String? = nil, createdAfter: Int64? = nil, createdBefore: Int64? = nil, limit: Int64? = nil) {
            self.type = type
            self.metadata = metadata
            self.model = model
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.limit = limit
        }
    }
}
