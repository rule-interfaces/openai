public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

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

extension OpenAI.Upload.Status {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension OpenAI.Upload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case cancelled
        case expired
        case other(String)
    }
}
