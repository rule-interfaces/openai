public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileBatchObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var vectorStoreId: String
        public var status: OpenAI.VectorStoreFileBatchObject.Status
        public var fileCounts: OpenAI.VectorStoreFileBatchObject.FileCounts

        public init(id: String, object: String, createdAt: Int64, vectorStoreId: String, status: OpenAI.VectorStoreFileBatchObject.Status, fileCounts: OpenAI.VectorStoreFileBatchObject.FileCounts) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.fileCounts = fileCounts
        }
    }
}

extension OpenAI.VectorStoreFileBatchObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case cancelled
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "cancelled": .cancelled
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .cancelled: "cancelled"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.VectorStoreFileBatchObject {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileContentResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.VectorStoreFileContentResponse.Data]
        public var hasMore: Bool
        public var nextPage: String?

        public init(object: String, data: [OpenAI.VectorStoreFileContentResponse.Data], hasMore: Bool, nextPage: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI.VectorStoreFileContentResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?

        public init(type: String? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}
