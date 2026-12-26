public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponse: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.BetaModelIdsResponses
        public var tools: [OpenAI.BetaTool]
        public var toolChoice: OpenAI.BetaToolChoiceParam
        public var id: String
        public let object: OpenAI.BetaResponse.Object
        public var createdAt: Double
        public var output: [OpenAI.BetaOutputItem]
        public var parallelToolCalls: Bool
        public var metadata: [String: String]?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: OpenAI.BetaResponse.PromptCacheRetention?
        public var previousResponseId: String?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: OpenAI.BetaResponseTextParam?
        public var prompt: OpenAI.BetaResponse.Prompt?
        public var image: OpenAI.BetaResolvedImageOptions?
        public var serviceTier: OpenAI.BetaResponse.ServiceTier?
        public var truncation: OpenAI.BetaResponse.Truncation?
        public var status: OpenAI.BetaResponse.Status?
        public var accessPrograms: OpenAI.BetaAccessProgramsBody?
        public var completedAt: Double?
        public var error: OpenAI.BetaResponse.ErrorValue?
        public var incompleteDetails: OpenAI.BetaResponse.IncompleteDetails?
        public var inputTransformations: [OpenAI.BetaReasoningInputTransformation]?
        public var reasoning: OpenAI.BetaResolvedReasoning?
        public var instructions: OpenAI.BetaResponse.Instructions?
        public var outputText: String?
        public var usage: OpenAI.BetaResponseUsage?
        public var toolUsage: OpenAI.BetaResponseToolUsage?
        public var promptCacheOptions: OpenAI.BetaPromptCacheOptions?
        public var promptCacheDiagnostics: OpenAI.BetaPromptCacheDiagnostics?
        public var moderation: OpenAI.BetaModeration?
        public var conversation: OpenAI.BetaResponseConversation?
        public var maxOutputTokens: Int64?

        public init(
            model: OpenAI.BetaModelIdsResponses,
            tools: [OpenAI.BetaTool],
            toolChoice: OpenAI.BetaToolChoiceParam,
            id: String,
            createdAt: Double,
            output: [OpenAI.BetaOutputItem],
            parallelToolCalls: Bool,
            metadata: [String: String]? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAI.BetaResponse.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: OpenAI.BetaResponseTextParam? = nil,
            prompt: OpenAI.BetaResponse.Prompt? = nil,
            image: OpenAI.BetaResolvedImageOptions? = nil,
            serviceTier: OpenAI.BetaResponse.ServiceTier? = nil,
            truncation: OpenAI.BetaResponse.Truncation? = nil,
            status: OpenAI.BetaResponse.Status? = nil,
            accessPrograms: OpenAI.BetaAccessProgramsBody? = nil,
            completedAt: Double? = nil,
            error: OpenAI.BetaResponse.ErrorValue? = nil,
            incompleteDetails: OpenAI.BetaResponse.IncompleteDetails? = nil,
            inputTransformations: [OpenAI.BetaReasoningInputTransformation]? = nil,
            reasoning: OpenAI.BetaResolvedReasoning? = nil,
            instructions: OpenAI.BetaResponse.Instructions? = nil,
            outputText: String? = nil,
            usage: OpenAI.BetaResponseUsage? = nil,
            toolUsage: OpenAI.BetaResponseToolUsage? = nil,
            promptCacheOptions: OpenAI.BetaPromptCacheOptions? = nil,
            promptCacheDiagnostics: OpenAI.BetaPromptCacheDiagnostics? = nil,
            moderation: OpenAI.BetaModeration? = nil,
            conversation: OpenAI.BetaResponseConversation? = nil,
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
            model: OpenAI.BetaModelIdsResponses,
            tools: [OpenAI.BetaTool],
            toolChoice: OpenAI.BetaToolChoiceParam,
            id: String,
            object: OpenAI.BetaResponse.Object,
            createdAt: Double,
            output: [OpenAI.BetaOutputItem],
            parallelToolCalls: Bool,
            metadata: [String: String]?,
            topLogprobs: Int64?,
            temperature: Double?,
            topP: Double?,
            user: String?,
            safetyIdentifier: String?,
            promptCacheKey: String?,
            promptCacheRetention: OpenAI.BetaResponse.PromptCacheRetention?,
            previousResponseId: String?,
            background: Bool?,
            maxToolCalls: Int64?,
            text: OpenAI.BetaResponseTextParam?,
            prompt: OpenAI.BetaResponse.Prompt?,
            image: OpenAI.BetaResolvedImageOptions?,
            serviceTier: OpenAI.BetaResponse.ServiceTier?,
            truncation: OpenAI.BetaResponse.Truncation?,
            status: OpenAI.BetaResponse.Status?,
            accessPrograms: OpenAI.BetaAccessProgramsBody?,
            completedAt: Double?,
            error: OpenAI.BetaResponse.ErrorValue?,
            incompleteDetails: OpenAI.BetaResponse.IncompleteDetails?,
            inputTransformations: [OpenAI.BetaReasoningInputTransformation]?,
            reasoning: OpenAI.BetaResolvedReasoning?,
            instructions: OpenAI.BetaResponse.Instructions?,
            outputText: String?,
            usage: OpenAI.BetaResponseUsage?,
            toolUsage: OpenAI.BetaResponseToolUsage?,
            promptCacheOptions: OpenAI.BetaPromptCacheOptions?,
            promptCacheDiagnostics: OpenAI.BetaPromptCacheDiagnostics?,
            moderation: OpenAI.BetaModeration?,
            conversation: OpenAI.BetaResponseConversation?,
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

extension OpenAI.BetaResponse.PromptCacheRetention {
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

extension OpenAI.BetaResponse.Prompt.Variables {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContent(try OpenAI.BetaInputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContent(try OpenAI.BetaInputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContent(try OpenAI.BetaInputFileContent.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .betaInputTextContent(let value): try OpenAI.BetaInputTextContent.coder.json(value)
                case .betaInputImageContent(let value): try OpenAI.BetaInputImageContent.coder.json(value)
                case .betaInputFileContent(let value): try OpenAI.BetaInputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaResponse.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case betaInputTextContent(OpenAI.BetaInputTextContent)
        indirect case betaInputImageContent(OpenAI.BetaInputImageContent)
        indirect case betaInputFileContent(OpenAI.BetaInputFileContent)
        case other(JSON)
    }
}

extension OpenAI.BetaResponse.ServiceTier {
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

extension OpenAI.BetaResponse.Truncation {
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

extension OpenAI.BetaResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponse.Status {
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

extension OpenAI.BetaResponse.ErrorValue.Code {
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

extension OpenAI.BetaResponse.ErrorValue {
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

extension OpenAI.BetaResponse.IncompleteDetails.Reason {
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

extension OpenAI.BetaResponse.IncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxOutputTokens
        case maxMessages
        case contentFilter
        case steered
        case reasoningDeadlineExceeded
        case other(String)
    }
}

extension OpenAI.BetaResponse.Instructions {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.BetaInputItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.BetaInputItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaResponse {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension OpenAI.BetaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAI.BetaResponse.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAI.BetaResponse.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}

extension OpenAI.BetaResponse {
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

extension OpenAI.BetaResponse {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension OpenAI.BetaResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension OpenAI.BetaResponse {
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

extension OpenAI.BetaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorValue: Hashable, Sendable, JSON.Coded {
        public var code: OpenAI.BetaResponse.ErrorValue.Code
        public var message: String
        public var type: String?
        public var param: String?
        public var misalignment: OpenAI.BetaMisalignmentErrorDetailsResource?

        public init(code: OpenAI.BetaResponse.ErrorValue.Code, message: String, type: String? = nil, param: String? = nil, misalignment: OpenAI.BetaMisalignmentErrorDetailsResource? = nil) {
            self.code = code
            self.message = message
            self.type = type
            self.param = param
            self.misalignment = misalignment
        }
    }
}

extension OpenAI.BetaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: OpenAI.BetaResponse.IncompleteDetails.Reason?

        public init(reason: OpenAI.BetaResponse.IncompleteDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension OpenAI.BetaResponse {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaInputItem])
        case other(JSON)
    }
}
