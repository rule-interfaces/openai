public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.Batch.Object
        public var endpoint: String
        public var inputFileId: String
        public var completionWindow: String
        public var status: OpenAI.Batch.Status
        public var createdAt: Int64
        public var model: String?
        public var errors: OpenAI.Batch.Errors?
        public var outputFileId: String?
        public var errorFileId: String?
        public var inProgressAt: Int64?
        public var expiresAt: Int64?
        public var finalizingAt: Int64?
        public var completedAt: Int64?
        public var failedAt: Int64?
        public var expiredAt: Int64?
        public var cancellingAt: Int64?
        public var cancelledAt: Int64?
        public var requestCounts: OpenAI.BatchRequestCounts?
        public var usage: OpenAI.Batch.Usage?
        public var metadata: [String: String]?

        public init(
            id: String,
            endpoint: String,
            inputFileId: String,
            completionWindow: String,
            status: OpenAI.Batch.Status,
            createdAt: Int64,
            model: String? = nil,
            errors: OpenAI.Batch.Errors? = nil,
            outputFileId: String? = nil,
            errorFileId: String? = nil,
            inProgressAt: Int64? = nil,
            expiresAt: Int64? = nil,
            finalizingAt: Int64? = nil,
            completedAt: Int64? = nil,
            failedAt: Int64? = nil,
            expiredAt: Int64? = nil,
            cancellingAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            requestCounts: OpenAI.BatchRequestCounts? = nil,
            usage: OpenAI.Batch.Usage? = nil,
            metadata: [String: String]? = nil
        ) {
            self.id = id
            self.endpoint = endpoint
            self.inputFileId = inputFileId
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.object = .batch
        }

        private init(
            id: String,
            object: OpenAI.Batch.Object,
            endpoint: String,
            inputFileId: String,
            completionWindow: String,
            status: OpenAI.Batch.Status,
            createdAt: Int64,
            model: String?,
            errors: OpenAI.Batch.Errors?,
            outputFileId: String?,
            errorFileId: String?,
            inProgressAt: Int64?,
            expiresAt: Int64?,
            finalizingAt: Int64?,
            completedAt: Int64?,
            failedAt: Int64?,
            expiredAt: Int64?,
            cancellingAt: Int64?,
            cancelledAt: Int64?,
            requestCounts: OpenAI.BatchRequestCounts?,
            usage: OpenAI.Batch.Usage?,
            metadata: [String: String]?
        ) {
            self.id = id
            self.object = object
            self.endpoint = endpoint
            self.inputFileId = inputFileId
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
        }
    }
}

extension OpenAI.Batch.Object {
    public var description: String { rawValue }
}

extension OpenAI.Batch.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating": .validating
            case "failed": .failed
            case "in_progress": .inProgress
            case "finalizing": .finalizing
            case "completed": .completed
            case "expired": .expired
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validating: "validating"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .finalizing: "finalizing"
        case .completed: "completed"
        case .expired: "expired"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension OpenAI.Batch.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64

        public init(cachedTokens: Int64) {
            self.cachedTokens = cachedTokens
        }
    }
}

extension OpenAI.Batch.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64

        public init(reasoningTokens: Int64) {
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension OpenAI.Batch {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}

extension OpenAI.Batch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var data: [OpenAI.BatchError]?

        public init(object: String? = nil, data: [OpenAI.BatchError]? = nil) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI.Batch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validating
        case failed
        case inProgress
        case finalizing
        case completed
        case expired
        case cancelling
        case cancelled
        case other(String)
    }
}

extension OpenAI.Batch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: OpenAI.Batch.Usage.InputTokensDetails
        public var outputTokens: Int64
        public var outputTokensDetails: OpenAI.Batch.Usage.OutputTokensDetails
        public var totalTokens: Int64

        public init(
            inputTokens: Int64,
            inputTokensDetails: OpenAI.Batch.Usage.InputTokensDetails,
            outputTokens: Int64,
            outputTokensDetails: OpenAI.Batch.Usage.OutputTokensDetails,
            totalTokens: Int64
        ) {
            self.inputTokens = inputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokens = outputTokens
            self.outputTokensDetails = outputTokensDetails
            self.totalTokens = totalTokens
        }
    }
}
