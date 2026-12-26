public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var choices: [OpenAI.CreateChatCompletionResponse.Choices]
        public var created: Int64
        public var model: String
        public let object: OpenAI.CreateChatCompletionResponse.Object
        public var metadata: [String: String]?
        public var serviceTier: OpenAI.CreateChatCompletionResponse.ServiceTier?
        public var systemFingerprint: String?
        public var usage: OpenAI.CompletionUsage?
        public var moderation: OpenAI.ChatCompletionModeration?

        public init(
            id: String,
            choices: [OpenAI.CreateChatCompletionResponse.Choices],
            created: Int64,
            model: String,
            metadata: [String: String]? = nil,
            serviceTier: OpenAI.CreateChatCompletionResponse.ServiceTier? = nil,
            systemFingerprint: String? = nil,
            usage: OpenAI.CompletionUsage? = nil,
            moderation: OpenAI.ChatCompletionModeration? = nil
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.metadata = metadata
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.moderation = moderation
            self.object = .chatCompletion
        }

        private init(
            id: String,
            choices: [OpenAI.CreateChatCompletionResponse.Choices],
            created: Int64,
            model: String,
            object: OpenAI.CreateChatCompletionResponse.Object,
            metadata: [String: String]?,
            serviceTier: OpenAI.CreateChatCompletionResponse.ServiceTier?,
            systemFingerprint: String?,
            usage: OpenAI.CompletionUsage?,
            moderation: OpenAI.ChatCompletionModeration?
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.object = object
            self.metadata = metadata
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.moderation = moderation
        }
    }
}

extension OpenAI.CreateChatCompletionResponse.Choices.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "length": .length
            case "tool_calls": .toolCalls
            case "content_filter": .contentFilter
            case "function_call": .functionCall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .length: "length"
        case .toolCalls: "tool_calls"
        case .contentFilter: "content_filter"
        case .functionCall: "function_call"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateChatCompletionResponse.Choices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case length
        case toolCalls
        case contentFilter
        case functionCall
        case other(String)
    }
}

extension OpenAI.CreateChatCompletionResponse.Choices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logprobs: Hashable, Sendable, JSON.Coded {
        public var content: [OpenAI.ChatCompletionTokenLogprob]?
        public var refusal: [OpenAI.ChatCompletionTokenLogprob]?

        public init(content: [OpenAI.ChatCompletionTokenLogprob]? = nil, refusal: [OpenAI.ChatCompletionTokenLogprob]? = nil) {
            self.content = content
            self.refusal = refusal
        }
    }
}

extension OpenAI.CreateChatCompletionResponse.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "flex": .flex
            case "scale": .scale
            case "priority": .priority
            case "fast": .fast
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
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateChatCompletionResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.CreateChatCompletionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var finishReason: OpenAI.CreateChatCompletionResponse.Choices.FinishReason
        public var index: Int64
        public var message: OpenAI.ChatCompletionResponseMessage
        public var logprobs: OpenAI.CreateChatCompletionResponse.Choices.Logprobs?

        public init(
            finishReason: OpenAI.CreateChatCompletionResponse.Choices.FinishReason,
            index: Int64,
            message: OpenAI.ChatCompletionResponseMessage,
            logprobs: OpenAI.CreateChatCompletionResponse.Choices.Logprobs? = nil
        ) {
            self.finishReason = finishReason
            self.index = index
            self.message = message
            self.logprobs = logprobs
        }
    }
}

extension OpenAI.CreateChatCompletionResponse {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case flex
        case scale
        case priority
        case fast
        case other(String)
    }
}

extension OpenAI.CreateChatCompletionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletion = "chat.completion"
    }
}
