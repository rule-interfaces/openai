public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.RunObject.Object
        public var createdAt: Int64
        public var threadId: String
        public var assistantId: String
        public var status: OpenAI.RunObject.Status
        public var model: String
        public var instructions: String
        public var tools: [OpenAI.RunObject.Tools]
        public var parallelToolCalls: Bool
        public var requiredAction: OpenAI.RunObject.RequiredAction?
        public var lastError: OpenAI.RunObject.LastError?
        public var expiresAt: Int64?
        public var startedAt: Int64?
        public var cancelledAt: Int64?
        public var failedAt: Int64?
        public var completedAt: Int64?
        public var incompleteDetails: OpenAI.RunObject.IncompleteDetails?
        public var metadata: [String: String]?
        public var usage: OpenAI.RunObject.Usage?
        public var temperature: Double?
        public var topP: Double?
        public var maxPromptTokens: Int64?
        public var maxCompletionTokens: Int64?
        public var truncationStrategy: OpenAI.TruncationObject?
        public var toolChoice: OpenAI.AssistantsApiToolChoiceOption?
        public var responseFormat: OpenAI.AssistantsApiResponseFormatOption?

        public init(
            id: String,
            createdAt: Int64,
            threadId: String,
            assistantId: String,
            status: OpenAI.RunObject.Status,
            model: String,
            instructions: String,
            tools: [OpenAI.RunObject.Tools],
            parallelToolCalls: Bool,
            requiredAction: OpenAI.RunObject.RequiredAction? = nil,
            lastError: OpenAI.RunObject.LastError? = nil,
            expiresAt: Int64? = nil,
            startedAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            failedAt: Int64? = nil,
            completedAt: Int64? = nil,
            incompleteDetails: OpenAI.RunObject.IncompleteDetails? = nil,
            metadata: [String: String]? = nil,
            usage: OpenAI.RunObject.Usage? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            maxPromptTokens: Int64? = nil,
            maxCompletionTokens: Int64? = nil,
            truncationStrategy: OpenAI.TruncationObject? = nil,
            toolChoice: OpenAI.AssistantsApiToolChoiceOption? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.assistantId = assistantId
            self.status = status
            self.model = model
            self.instructions = instructions
            self.tools = tools
            self.parallelToolCalls = parallelToolCalls
            self.requiredAction = requiredAction
            self.lastError = lastError
            self.expiresAt = expiresAt
            self.startedAt = startedAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.incompleteDetails = incompleteDetails
            self.metadata = metadata
            self.usage = usage
            self.temperature = temperature
            self.topP = topP
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.responseFormat = responseFormat
            self.object = .threadRun
        }

        private init(
            id: String,
            object: OpenAI.RunObject.Object,
            createdAt: Int64,
            threadId: String,
            assistantId: String,
            status: OpenAI.RunObject.Status,
            model: String,
            instructions: String,
            tools: [OpenAI.RunObject.Tools],
            parallelToolCalls: Bool,
            requiredAction: OpenAI.RunObject.RequiredAction?,
            lastError: OpenAI.RunObject.LastError?,
            expiresAt: Int64?,
            startedAt: Int64?,
            cancelledAt: Int64?,
            failedAt: Int64?,
            completedAt: Int64?,
            incompleteDetails: OpenAI.RunObject.IncompleteDetails?,
            metadata: [String: String]?,
            usage: OpenAI.RunObject.Usage?,
            temperature: Double?,
            topP: Double?,
            maxPromptTokens: Int64?,
            maxCompletionTokens: Int64?,
            truncationStrategy: OpenAI.TruncationObject?,
            toolChoice: OpenAI.AssistantsApiToolChoiceOption?,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.assistantId = assistantId
            self.status = status
            self.model = model
            self.instructions = instructions
            self.tools = tools
            self.parallelToolCalls = parallelToolCalls
            self.requiredAction = requiredAction
            self.lastError = lastError
            self.expiresAt = expiresAt
            self.startedAt = startedAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.incompleteDetails = incompleteDetails
            self.metadata = metadata
            self.usage = usage
            self.temperature = temperature
            self.topP = topP
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.responseFormat = responseFormat
        }
    }
}

extension OpenAI.RunObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.RunObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "requires_action": .requiresAction
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            case "failed": .failed
            case "completed": .completed
            case "incomplete": .incomplete
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .inProgress: "in_progress"
        case .requiresAction: "requires_action"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension OpenAI.RunObject.RequiredAction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunObject.RequiredAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case submitToolOutputs = "submit_tool_outputs"
    }
}

extension OpenAI.RunObject.RequiredAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitToolOutputs: Hashable, Sendable, JSON.Coded {
        public var toolCalls: [OpenAI.RunToolCallObject]

        public init(toolCalls: [OpenAI.RunToolCallObject]) {
            self.toolCalls = toolCalls
        }
    }
}

extension OpenAI.RunObject.LastError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_error": .serverError
            case "rate_limit_exceeded": .rateLimitExceeded
            case "invalid_prompt": .invalidPrompt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverError: "server_error"
        case .rateLimitExceeded: "rate_limit_exceeded"
        case .invalidPrompt: "invalid_prompt"
        case .other(let value): value
        }
    }
}

extension OpenAI.RunObject.LastError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverError
        case rateLimitExceeded
        case invalidPrompt
        case other(String)
    }
}

extension OpenAI.RunObject.IncompleteDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_completion_tokens": .maxCompletionTokens
            case "max_prompt_tokens": .maxPromptTokens
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxCompletionTokens: "max_completion_tokens"
        case .maxPromptTokens: "max_prompt_tokens"
        case .other(let value): value
        }
    }
}

extension OpenAI.RunObject.IncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxCompletionTokens
        case maxPromptTokens
        case other(String)
    }
}

extension OpenAI.RunObject.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .assistantToolsFunction(try OpenAI.AssistantToolsFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .assistantToolsCode(try OpenAI.AssistantToolsCode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .assistantToolsFileSearch(try OpenAI.AssistantToolsFileSearch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .assistantToolsCode(let value): try OpenAI.AssistantToolsCode.coder.json(value)
                case .assistantToolsFileSearch(let value): try OpenAI.AssistantToolsFileSearch.coder.json(value)
                case .assistantToolsFunction(let value): try OpenAI.AssistantToolsFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRun = "thread.run"
    }
}

extension OpenAI.RunObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case requiresAction
        case cancelling
        case cancelled
        case failed
        case completed
        case incomplete
        case expired
        case other(String)
    }
}

extension OpenAI.RunObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredAction: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RunObject.RequiredAction.TypeValue
        public var submitToolOutputs: OpenAI.RunObject.RequiredAction.SubmitToolOutputs

        public init(submitToolOutputs: OpenAI.RunObject.RequiredAction.SubmitToolOutputs) {
            self.submitToolOutputs = submitToolOutputs
            self.type = .submitToolOutputs
        }

        private init(type: OpenAI.RunObject.RequiredAction.TypeValue, submitToolOutputs: OpenAI.RunObject.RequiredAction.SubmitToolOutputs) {
            self.type = type
            self.submitToolOutputs = submitToolOutputs
        }
    }
}

extension OpenAI.RunObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastError: Hashable, Sendable, JSON.Coded {
        public var code: OpenAI.RunObject.LastError.Code
        public var message: String

        public init(code: OpenAI.RunObject.LastError.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.RunObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: OpenAI.RunObject.IncompleteDetails.Reason?

        public init(reason: OpenAI.RunObject.IncompleteDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension OpenAI.RunObject {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearch(OpenAI.AssistantToolsFileSearch)
        indirect case assistantToolsFunction(OpenAI.AssistantToolsFunction)
        case other(JSON)
    }
}

extension OpenAI.RunObject {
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
