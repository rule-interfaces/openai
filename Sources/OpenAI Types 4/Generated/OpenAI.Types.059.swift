public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.VectorStoreObject.Object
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
            self.createdAt = createdAt
            self.name = name
            self.usageBytes = usageBytes
            self.fileCounts = fileCounts
            self.status = status
            self.expiresAfter = expiresAfter
            self.expiresAt = expiresAt
            self.lastActiveAt = lastActiveAt
            self.metadata = metadata
            self.object = .vectorStore
        }

        private init(
            id: String,
            object: OpenAI.VectorStoreObject.Object,
            createdAt: Int64,
            name: String,
            usageBytes: Int64,
            fileCounts: OpenAI.VectorStoreObject.FileCounts,
            status: OpenAI.VectorStoreObject.Status,
            expiresAfter: OpenAI.VectorStoreExpirationAfter?,
            expiresAt: Int64?,
            lastActiveAt: Int64?,
            metadata: [String: String]?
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

extension OpenAI.VectorStoreObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.VectorStoreObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expired": .expired
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expired: "expired"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension OpenAI.VectorStoreObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStore = "vector_store"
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
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expired
        case inProgress
        case completed
        case other(String)
    }
}
