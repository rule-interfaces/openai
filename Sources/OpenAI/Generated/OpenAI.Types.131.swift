public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var filename: String
        public var bytes: Int64
        public var purpose: String
        public var status: OpenAI.Upload.Status
        public var expiresAt: Int64
        public var object: String?
        public var file: OpenAI.OpenAIFile?

        public init(
            id: String,
            createdAt: Int64,
            filename: String,
            bytes: Int64,
            purpose: String,
            status: OpenAI.Upload.Status,
            expiresAt: Int64,
            object: String? = nil,
            file: OpenAI.OpenAIFile? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.filename = filename
            self.bytes = bytes
            self.purpose = purpose
            self.status = status
            self.expiresAt = expiresAt
            self.object = object
            self.file = file
        }
    }
}

extension OpenAI.Upload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case completed
        case cancelled
        case expired
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pending": .pending
                case "completed": .completed
                case "cancelled": .cancelled
                case "expired": .expired
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pending: "pending"
            case .completed: "completed"
            case .cancelled: "cancelled"
            case .expired: "expired"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadPart: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var uploadId: String
        public var object: String

        public init(id: String, createdAt: Int64, uploadId: String, object: String) {
            self.id = id
            self.createdAt = createdAt
            self.uploadId = uploadId
            self.object = object
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVectorStoreFilesResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.VectorStoreFileObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.VectorStoreFileObject], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}
