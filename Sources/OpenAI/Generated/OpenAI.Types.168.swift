public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionStreamResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var choices: [OpenAI.CreateChatCompletionStreamResponse.Choices]
        public var created: Int64
        public var model: String
        public var object: String
        public var obfuscation: String?
        public var serviceTier: OpenAI.CreateChatCompletionStreamResponse.ServiceTier?
        public var systemFingerprint: String?
        public var usage: OpenAI.CompletionUsage?
        public var moderation: OpenAI.ChatCompletionModeration?

        public init(
            id: String,
            choices: [OpenAI.CreateChatCompletionStreamResponse.Choices],
            created: Int64,
            model: String,
            object: String,
            obfuscation: String? = nil,
            serviceTier: OpenAI.CreateChatCompletionStreamResponse.ServiceTier? = nil,
            systemFingerprint: String? = nil,
            usage: OpenAI.CompletionUsage? = nil,
            moderation: OpenAI.ChatCompletionModeration? = nil
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.object = object
            self.obfuscation = obfuscation
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.moderation = moderation
        }
    }
}

extension OpenAI.CreateChatCompletionStreamResponse.Choices {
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

extension OpenAI.CreateChatCompletionStreamResponse.Choices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case stop
        case length
        case toolCalls
        case contentFilter
        case functionCall
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI.CreateChatCompletionStreamResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var delta: OpenAI.ChatCompletionStreamResponseDelta
        public var index: Int64
        public var logprobs: OpenAI.CreateChatCompletionStreamResponse.Choices.Logprobs?
        public var finishReason: OpenAI.CreateChatCompletionStreamResponse.Choices.FinishReason?

        public init(
            delta: OpenAI.ChatCompletionStreamResponseDelta,
            index: Int64,
            logprobs: OpenAI.CreateChatCompletionStreamResponse.Choices.Logprobs? = nil,
            finishReason: OpenAI.CreateChatCompletionStreamResponse.Choices.FinishReason? = nil
        ) {
            self.delta = delta
            self.index = index
            self.logprobs = logprobs
            self.finishReason = finishReason
        }
    }
}

extension OpenAI.CreateChatCompletionStreamResponse {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case `default`
        case flex
        case scale
        case priority
        case fast
        case other(String)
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
        public var rawValue: String {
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
}
