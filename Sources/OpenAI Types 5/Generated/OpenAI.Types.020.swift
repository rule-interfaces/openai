public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.RunStepObject.Object
        public var createdAt: Int64
        public var assistantId: String
        public var threadId: String
        public var runId: String
        public var type: OpenAI.RunStepObject.TypeValue
        public var status: OpenAI.RunStepObject.Status
        public var stepDetails: OpenAI.RunStepObject.StepDetails
        public var lastError: OpenAI.RunStepObject.LastError?
        public var expiredAt: Int64?
        public var cancelledAt: Int64?
        public var failedAt: Int64?
        public var completedAt: Int64?
        public var metadata: [String: String]?
        public var usage: OpenAI.RunStepObject.Usage?

        public init(
            id: String,
            createdAt: Int64,
            assistantId: String,
            threadId: String,
            runId: String,
            type: OpenAI.RunStepObject.TypeValue,
            status: OpenAI.RunStepObject.Status,
            stepDetails: OpenAI.RunStepObject.StepDetails,
            lastError: OpenAI.RunStepObject.LastError? = nil,
            expiredAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            failedAt: Int64? = nil,
            completedAt: Int64? = nil,
            metadata: [String: String]? = nil,
            usage: OpenAI.RunStepObject.Usage? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.assistantId = assistantId
            self.threadId = threadId
            self.runId = runId
            self.type = type
            self.status = status
            self.stepDetails = stepDetails
            self.lastError = lastError
            self.expiredAt = expiredAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.metadata = metadata
            self.usage = usage
            self.object = .threadRunStep
        }

        private init(
            id: String,
            object: OpenAI.RunStepObject.Object,
            createdAt: Int64,
            assistantId: String,
            threadId: String,
            runId: String,
            type: OpenAI.RunStepObject.TypeValue,
            status: OpenAI.RunStepObject.Status,
            stepDetails: OpenAI.RunStepObject.StepDetails,
            lastError: OpenAI.RunStepObject.LastError?,
            expiredAt: Int64?,
            cancelledAt: Int64?,
            failedAt: Int64?,
            completedAt: Int64?,
            metadata: [String: String]?,
            usage: OpenAI.RunStepObject.Usage?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.assistantId = assistantId
            self.threadId = threadId
            self.runId = runId
            self.type = type
            self.status = status
            self.stepDetails = stepDetails
            self.lastError = lastError
            self.expiredAt = expiredAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.metadata = metadata
            self.usage = usage
        }
    }
}

extension OpenAI.RunStepObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.RunStepObject.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message_creation": .messageCreation
            case "tool_calls": .toolCalls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageCreation: "message_creation"
        case .toolCalls: "tool_calls"
        case .other(let value): value
        }
    }
}

extension OpenAI.RunStepObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "cancelled": .cancelled
            case "failed": .failed
            case "completed": .completed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .completed: "completed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension OpenAI.RunStepObject.StepDetails {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message_creation") { return .runStepDetailsMessageCreationObject(try OpenAI.RunStepDetailsMessageCreationObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_calls") { return .runStepDetailsToolCallsObject(try OpenAI.RunStepDetailsToolCallsObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDetailsMessageCreationObject(let value): try OpenAI.RunStepDetailsMessageCreationObject.coder.json(value)
                case .runStepDetailsToolCallsObject(let value): try OpenAI.RunStepDetailsToolCallsObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStepObject.LastError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_error": .serverError
            case "rate_limit_exceeded": .rateLimitExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverError: "server_error"
        case .rateLimitExceeded: "rate_limit_exceeded"
        case .other(let value): value
        }
    }
}

extension OpenAI.RunStepObject.LastError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverError
        case rateLimitExceeded
        case other(String)
    }
}

extension OpenAI.RunStepObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStep = "thread.run.step"
    }
}

extension OpenAI.RunStepObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageCreation
        case toolCalls
        case other(String)
    }
}

extension OpenAI.RunStepObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelled
        case failed
        case completed
        case expired
        case other(String)
    }
}

extension OpenAI.RunStepObject {
    public enum StepDetails: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsMessageCreationObject(OpenAI.RunStepDetailsMessageCreationObject)
        indirect case runStepDetailsToolCallsObject(OpenAI.RunStepDetailsToolCallsObject)
        case other(JSON)
    }
}

extension OpenAI.RunStepObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastError: Hashable, Sendable, JSON.Coded {
        public var code: OpenAI.RunStepObject.LastError.Code
        public var message: String

        public init(code: OpenAI.RunStepObject.LastError.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.RunStepObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64

        public init(completionTokens: Int64, promptTokens: Int64, totalTokens: Int64) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
        }
    }
}
