public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVectorStoreFileResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public var object: String

        public init(id: String, deleted: Bool, object: String) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVectorStoresResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.VectorStoreObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.VectorStoreObject], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreExpirationAfter: Hashable, Sendable, JSON.Coded {
        public var anchor: String
        public var days: Int64

        public init(anchor: String, days: Int64) {
            self.anchor = anchor
            self.days = days
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var `static`: OpenAI.StaticChunkingStrategy

        public init(type: String, static: OpenAI.StaticChunkingStrategy) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var name: String
        public var usageBytes: Int64
        public var fileCounts: OpenAI.VectorStoreObject.FileCounts
        public var status: OpenAI.VectorStoreObject.Status
        public var expiresAfter: OpenAI.VectorStoreExpirationAfter?
        public var expiresAt: Int64?
        public var lastActiveAt: Int64?
        public var metadata: [String: String]?

        public init(
            id: String,
            object: String,
            createdAt: Int64,
            name: String,
            usageBytes: Int64,
            fileCounts: OpenAI.VectorStoreObject.FileCounts,
            status: OpenAI.VectorStoreObject.Status,
            expiresAfter: OpenAI.VectorStoreExpirationAfter? = nil,
            expiresAt: Int64? = nil,
            lastActiveAt: Int64? = nil,
            metadata: [String: String]? = nil
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.name = name
            self.usageBytes = usageBytes
            self.fileCounts = fileCounts
            self.status = status
            self.expiresAfter = expiresAfter
            self.expiresAt = expiresAt
            self.lastActiveAt = lastActiveAt
            self.metadata = metadata
        }
    }
}

extension OpenAI.VectorStoreObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCounts: Hashable, Sendable, JSON.Coded {
        public var inProgress: Int64
        public var completed: Int64
        public var failed: Int64
        public var cancelled: Int64
        public var total: Int64

        public init(inProgress: Int64, completed: Int64, failed: Int64, cancelled: Int64, total: Int64) {
            self.inProgress = inProgress
            self.completed = completed
            self.failed = failed
            self.cancelled = cancelled
            self.total = total
        }
    }
}

extension OpenAI.VectorStoreObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case expired
        case inProgress
        case completed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "expired": .expired
                case "in_progress": .inProgress
                case "completed": .completed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .expired: "expired"
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}
