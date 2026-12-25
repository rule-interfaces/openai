public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFilesResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OpenAIFile]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.OpenAIFile], firstId: String, lastId: String, hasMore: Bool) {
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
    public struct OpenAIFile: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var filename: String
        public var object: String
        public var purpose: OpenAI.OpenAIFile.Purpose
        public var status: OpenAI.OpenAIFile.Status
        public var bytes: Int64?
        public var expiresAt: Int64?
        public var statusDetails: String?

        public init(
            id: String,
            createdAt: Int64,
            filename: String,
            object: String,
            purpose: OpenAI.OpenAIFile.Purpose,
            status: OpenAI.OpenAIFile.Status,
            bytes: Int64? = nil,
            expiresAt: Int64? = nil,
            statusDetails: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.filename = filename
            self.object = object
            self.purpose = purpose
            self.status = status
            self.bytes = bytes
            self.expiresAt = expiresAt
            self.statusDetails = statusDetails
        }
    }
}

extension OpenAI.OpenAIFile {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case assistants
        case assistantsOutput
        case batch
        case batchOutput
        case fineTune
        case fineTuneResults
        case vision
        case userData
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "assistants": .assistants
                case "assistants_output": .assistantsOutput
                case "batch": .batch
                case "batch_output": .batchOutput
                case "fine-tune": .fineTune
                case "fine-tune-results": .fineTuneResults
                case "vision": .vision
                case "user_data": .userData
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .assistants: "assistants"
            case .assistantsOutput: "assistants_output"
            case .batch: "batch"
            case .batchOutput: "batch_output"
            case .fineTune: "fine-tune"
            case .fineTuneResults: "fine-tune-results"
            case .vision: "vision"
            case .userData: "user_data"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.OpenAIFile {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case uploaded
        case processed
        case error
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "uploaded": .uploaded
                case "processed": .processed
                case "error": .error
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .uploaded: "uploaded"
            case .processed: "processed"
            case .error: "error"
            case .other(let value): value
            }
        }
    }
}
