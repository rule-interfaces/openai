public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileBatchObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.VectorStoreFileBatchObject.Object
        public var createdAt: Int64
        public var vectorStoreId: String
        public var status: OpenAI.VectorStoreFileBatchObject.Status
        public var fileCounts: OpenAI.VectorStoreFileBatchObject.FileCounts

        public init(id: String, createdAt: Int64, vectorStoreId: String, status: OpenAI.VectorStoreFileBatchObject.Status, fileCounts: OpenAI.VectorStoreFileBatchObject.FileCounts) {
            self.id = id
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.fileCounts = fileCounts
            self.object = .vectorStoreFileBatch
        }

        private init(
            id: String,
            object: OpenAI.VectorStoreFileBatchObject.Object,
            createdAt: Int64,
            vectorStoreId: String,
            status: OpenAI.VectorStoreFileBatchObject.Status,
            fileCounts: OpenAI.VectorStoreFileBatchObject.FileCounts
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.fileCounts = fileCounts
        }
    }
}

extension OpenAI.VectorStoreFileBatchObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.VectorStoreFileBatchObject.Status {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.VectorStoreFileBatchObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStoreFileBatch = "vector_store.file_batch"
    }
}

extension OpenAI.VectorStoreFileBatchObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case cancelled
        case failed
        case other(String)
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
