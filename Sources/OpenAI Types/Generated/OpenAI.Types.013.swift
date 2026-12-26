public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.ModelIdsResponses
        public var tools: [OpenAI.Tool]
        public var toolChoice: OpenAI.ToolChoiceParam
        public var id: String
        public let object: OpenAI.Response.Object
        public var createdAt: Double
        public var output: [OpenAI.OutputItem]
        public var parallelToolCalls: Bool
        public var metadata: [String: String]?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: OpenAI.Response.PromptCacheRetention?
        public var previousResponseId: String?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: OpenAI.ResponseTextParam?
        public var prompt: OpenAI.Response.Prompt?
        public var image: OpenAI.ResolvedImageOptions?
        public var serviceTier: OpenAI.Response.ServiceTier?
        public var truncation: OpenAI.Response.Truncation?
        public var status: OpenAI.Response.Status?
        public var accessPrograms: OpenAI.AccessProgramsBody?
        public var completedAt: Double?
        public var error: OpenAI.Response.ErrorValue?
        public var incompleteDetails: OpenAI.Response.IncompleteDetails?
        public var inputTransformations: [OpenAI.ReasoningInputTransformation]?
        public var reasoning: OpenAI.ResolvedReasoning?
        public var instructions: OpenAI.Response.Instructions?
        public var outputText: String?
        public var usage: OpenAI.ResponseUsage?
        public var toolUsage: OpenAI.ResponseToolUsage?
        public var promptCacheOptions: OpenAI.PromptCacheOptions?
        public var promptCacheDiagnostics: OpenAI.PromptCacheDiagnostics?
        public var moderation: OpenAI.Moderation?
        public var conversation: OpenAI.ResponseConversation?
        public var maxOutputTokens: Int64?

        public init(
            model: OpenAI.ModelIdsResponses,
            tools: [OpenAI.Tool],
            toolChoice: OpenAI.ToolChoiceParam,
            id: String,
            createdAt: Double,
            output: [OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: [String: String]? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAI.Response.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: OpenAI.ResponseTextParam? = nil,
            prompt: OpenAI.Response.Prompt? = nil,
            image: OpenAI.ResolvedImageOptions? = nil,
            serviceTier: OpenAI.Response.ServiceTier? = nil,
            truncation: OpenAI.Response.Truncation? = nil,
            status: OpenAI.Response.Status? = nil,
            accessPrograms: OpenAI.AccessProgramsBody? = nil,
            completedAt: Double? = nil,
            error: OpenAI.Response.ErrorValue? = nil,
            incompleteDetails: OpenAI.Response.IncompleteDetails? = nil,
            inputTransformations: [OpenAI.ReasoningInputTransformation]? = nil,
            reasoning: OpenAI.ResolvedReasoning? = nil,
            instructions: OpenAI.Response.Instructions? = nil,
            outputText: String? = nil,
            usage: OpenAI.ResponseUsage? = nil,
            toolUsage: OpenAI.ResponseToolUsage? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptions? = nil,
            promptCacheDiagnostics: OpenAI.PromptCacheDiagnostics? = nil,
            moderation: OpenAI.Moderation? = nil,
            conversation: OpenAI.ResponseConversation? = nil,
            maxOutputTokens: Int64? = nil
        ) {
            self.model = model
            self.tools = tools
            self.toolChoice = toolChoice
            self.id = id
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.prompt = prompt
            self.image = image
            self.serviceTier = serviceTier
            self.truncation = truncation
            self.status = status
            self.accessPrograms = accessPrograms
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.inputTransformations = inputTransformations
            self.reasoning = reasoning
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.toolUsage = toolUsage
            self.promptCacheOptions = promptCacheOptions
            self.promptCacheDiagnostics = promptCacheDiagnostics
            self.moderation = moderation
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.object = .response
        }

        private init(
            model: OpenAI.ModelIdsResponses,
            tools: [OpenAI.Tool],
            toolChoice: OpenAI.ToolChoiceParam,
            id: String,
            object: OpenAI.Response.Object,
            createdAt: Double,
            output: [OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: [String: String]?,
            topLogprobs: Int64?,
            temperature: Double?,
            topP: Double?,
            user: String?,
            safetyIdentifier: String?,
            promptCacheKey: String?,
            promptCacheRetention: OpenAI.Response.PromptCacheRetention?,
            previousResponseId: String?,
            background: Bool?,
            maxToolCalls: Int64?,
            text: OpenAI.ResponseTextParam?,
            prompt: OpenAI.Response.Prompt?,
            image: OpenAI.ResolvedImageOptions?,
            serviceTier: OpenAI.Response.ServiceTier?,
            truncation: OpenAI.Response.Truncation?,
            status: OpenAI.Response.Status?,
            accessPrograms: OpenAI.AccessProgramsBody?,
            completedAt: Double?,
            error: OpenAI.Response.ErrorValue?,
            incompleteDetails: OpenAI.Response.IncompleteDetails?,
            inputTransformations: [OpenAI.ReasoningInputTransformation]?,
            reasoning: OpenAI.ResolvedReasoning?,
            instructions: OpenAI.Response.Instructions?,
            outputText: String?,
            usage: OpenAI.ResponseUsage?,
            toolUsage: OpenAI.ResponseToolUsage?,
            promptCacheOptions: OpenAI.PromptCacheOptions?,
            promptCacheDiagnostics: OpenAI.PromptCacheDiagnostics?,
            moderation: OpenAI.Moderation?,
            conversation: OpenAI.ResponseConversation?,
            maxOutputTokens: Int64?
        ) {
            self.model = model
            self.tools = tools
            self.toolChoice = toolChoice
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.prompt = prompt
            self.image = image
            self.serviceTier = serviceTier
            self.truncation = truncation
            self.status = status
            self.accessPrograms = accessPrograms
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.inputTransformations = inputTransformations
            self.reasoning = reasoning
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.toolUsage = toolUsage
            self.promptCacheOptions = promptCacheOptions
            self.promptCacheDiagnostics = promptCacheDiagnostics
            self.moderation = moderation
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
        }
    }
}

extension OpenAI.Response.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension OpenAI.Response.Prompt.Variables {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Response.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
    }
}

extension OpenAI.Response.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "flex": .flex
            case "scale": .scale
            case "priority": .priority
            case "fast": .fast
            case "ultrafast": .ultrafast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .flex: "flex"
        case .scale: "scale"
        case .priority: "priority"
        case .fast: "fast"
        case .ultrafast: "ultrafast"
        case .other(let value): value
        }
    }
}

extension OpenAI.Response.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenAI.Response.Object {
    public var description: String { rawValue }
}

extension OpenAI.Response.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            case "in_progress": .inProgress
            case "cancelled": .cancelled
            case "queued": .queued
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .cancelled: "cancelled"
        case .queued: "queued"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.Response.ErrorValue.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_error": .serverError
            case "rate_limit_exceeded": .rateLimitExceeded
            case "invalid_prompt": .invalidPrompt
            case "data_residency_mismatch": .dataResidencyMismatch
            case "bio_policy": .bioPolicy
            case "misalignment_policy_violation": .misalignmentPolicyViolation
            case "vector_store_timeout": .vectorStoreTimeout
            case "invalid_image": .invalidImage
            case "invalid_image_format": .invalidImageFormat
            case "invalid_base64_image": .invalidBase64Image
            case "invalid_image_url": .invalidImageUrl
            case "image_too_large": .imageTooLarge
            case "image_too_small": .imageTooSmall
            case "image_parse_error": .imageParseError
            case "image_content_policy_violation": .imageContentPolicyViolation
            case "invalid_image_mode": .invalidImageMode
            case "image_file_too_large": .imageFileTooLarge
            case "unsupported_image_media_type": .unsupportedImageMediaType
            case "empty_image_file": .emptyImageFile
            case "failed_to_download_image": .failedToDownloadImage
            case "image_file_not_found": .imageFileNotFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverError: "server_error"
        case .rateLimitExceeded: "rate_limit_exceeded"
        case .invalidPrompt: "invalid_prompt"
        case .dataResidencyMismatch: "data_residency_mismatch"
        case .bioPolicy: "bio_policy"
        case .misalignmentPolicyViolation: "misalignment_policy_violation"
        case .vectorStoreTimeout: "vector_store_timeout"
        case .invalidImage: "invalid_image"
        case .invalidImageFormat: "invalid_image_format"
        case .invalidBase64Image: "invalid_base64_image"
        case .invalidImageUrl: "invalid_image_url"
        case .imageTooLarge: "image_too_large"
        case .imageTooSmall: "image_too_small"
        case .imageParseError: "image_parse_error"
        case .imageContentPolicyViolation: "image_content_policy_violation"
        case .invalidImageMode: "invalid_image_mode"
        case .imageFileTooLarge: "image_file_too_large"
        case .unsupportedImageMediaType: "unsupported_image_media_type"
        case .emptyImageFile: "empty_image_file"
        case .failedToDownloadImage: "failed_to_download_image"
        case .imageFileNotFound: "image_file_not_found"
        case .other(let value): value
        }
    }
}

extension OpenAI.Response.ErrorValue {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverError
        case rateLimitExceeded
        case invalidPrompt
        case dataResidencyMismatch
        case bioPolicy
        case misalignmentPolicyViolation
        case vectorStoreTimeout
        case invalidImage
        case invalidImageFormat
        case invalidBase64Image
        case invalidImageUrl
        case imageTooLarge
        case imageTooSmall
        case imageParseError
        case imageContentPolicyViolation
        case invalidImageMode
        case imageFileTooLarge
        case unsupportedImageMediaType
        case emptyImageFile
        case failedToDownloadImage
        case imageFileNotFound
        case other(String)
    }
}

extension OpenAI.Response.IncompleteDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_output_tokens": .maxOutputTokens
            case "max_messages": .maxMessages
            case "content_filter": .contentFilter
            case "steered": .steered
            case "reasoning_deadline_exceeded": .reasoningDeadlineExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxOutputTokens: "max_output_tokens"
        case .maxMessages: "max_messages"
        case .contentFilter: "content_filter"
        case .steered: "steered"
        case .reasoningDeadlineExceeded: "reasoning_deadline_exceeded"
        case .other(let value): value
        }
    }
}

extension OpenAI.Response.IncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxOutputTokens
        case maxMessages
        case contentFilter
        case steered
        case reasoningDeadlineExceeded
        case other(String)
    }
}

extension OpenAI.Response.Instructions {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.InputItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.InputItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Response {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension OpenAI.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAI.Response.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAI.Response.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}

extension OpenAI.Response {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case flex
        case scale
        case priority
        case fast
        case ultrafast
        case other(String)
    }
}

extension OpenAI.Response {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension OpenAI.Response {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension OpenAI.Response {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case inProgress
        case cancelled
        case queued
        case incomplete
        case other(String)
    }
}

extension OpenAI.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorValue: Hashable, Sendable, JSON.Coded {
        public var code: OpenAI.Response.ErrorValue.Code
        public var message: String
        public var type: String?
        public var param: String?
        public var misalignment: OpenAI.MisalignmentErrorDetailsResource?

        public init(code: OpenAI.Response.ErrorValue.Code, message: String, type: String? = nil, param: String? = nil, misalignment: OpenAI.MisalignmentErrorDetailsResource? = nil) {
            self.code = code
            self.message = message
            self.type = type
            self.param = param
            self.misalignment = misalignment
        }
    }
}

extension OpenAI.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: OpenAI.Response.IncompleteDetails.Reason?

        public init(reason: OpenAI.Response.IncompleteDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension OpenAI.Response {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputItem])
        case other(JSON)
    }
}
