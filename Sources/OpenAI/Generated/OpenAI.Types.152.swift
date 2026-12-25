public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryStoreList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.MemoryStoreResource]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.MemoryStoreResource], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryStoreResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var name: String?
        public var metadata: [String: String]?

        public init(id: String, createdAt: Int64, name: String? = nil, metadata: [String: String]? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionItemListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SessionTurnItemResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.SessionTurnItemResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTurnListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.TurnResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.TurnResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var sessionId: String
        public var agentId: String
        public var status: OpenAI.TurnResource.Status
        public var createdAt: Int64
        public var promptCacheOptions: OpenAI.PromptCacheOptionsResource?
        public var subagentId: String?
        public var startedAt: Int64?
        public var completedAt: Int64?
        public var error: OpenAI.SessionTurnErrorResource?
        public var usage: OpenAI.TokenUsageResource?

        public init(
            id: String,
            object: String,
            sessionId: String,
            agentId: String,
            status: OpenAI.TurnResource.Status,
            createdAt: Int64,
            promptCacheOptions: OpenAI.PromptCacheOptionsResource? = nil,
            subagentId: String? = nil,
            startedAt: Int64? = nil,
            completedAt: Int64? = nil,
            error: OpenAI.SessionTurnErrorResource? = nil,
            usage: OpenAI.TokenUsageResource? = nil
        ) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.agentId = agentId
            self.status = status
            self.createdAt = createdAt
            self.promptCacheOptions = promptCacheOptions
            self.subagentId = subagentId
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.error = error
            self.usage = usage
        }
    }
}

extension OpenAI.TurnResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case queued
        case inProgress
        case waiting
        case completed
        case failed
        case cancelled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "queued": .queued
                case "in_progress": .inProgress
                case "waiting": .waiting
                case "completed": .completed
                case "failed": .failed
                case "cancelled": .cancelled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .queued: "queued"
            case .inProgress: "in_progress"
            case .waiting: "waiting"
            case .completed: "completed"
            case .failed: "failed"
            case .cancelled: "cancelled"
            case .other(let value): value
            }
        }
    }
}
