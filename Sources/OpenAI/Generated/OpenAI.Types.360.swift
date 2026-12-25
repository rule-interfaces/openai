import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheWriteTokensDetails: Hashable, Sendable, JSON.Coded {
        @Named("ttl_30m_tokens")
        public var ttl30MTokens: Int64
        @Named("ttl_12h_tokens")
        public var ttl12HTokens: Int64

        public init(ttl30MTokens: Int64, ttl12HTokens: Int64) {
            self.ttl30MTokens = ttl30MTokens
            self.ttl12HTokens = ttl12HTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputMessageResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var role: OpenAI.BetaInputMessageResource.Role
        public var content: [OpenAI.BetaReturnedInputContent]
        public var agent: OpenAI.BetaAgentTag?
        public var status: OpenAI.BetaInputMessageResource.Status?

        public init(
            id: String,
            type: String,
            role: OpenAI.BetaInputMessageResource.Role,
            content: [OpenAI.BetaReturnedInputContent],
            agent: OpenAI.BetaAgentTag? = nil,
            status: OpenAI.BetaInputMessageResource.Status? = nil
        ) {
            self.id = id
            self.type = type
            self.role = role
            self.content = content
            self.agent = agent
            self.status = status
        }
    }
}

extension OpenAI.BetaInputMessageResource {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case system
        case developer
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "system": .system
                case "developer": .developer
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .system: "system"
            case .developer: "developer"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.BetaInputMessageResource {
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
