public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var choices: [OpenAI.CreateCompletionResponse.Choices]
        public var created: Int64
        public var model: String
        public let object: OpenAI.CreateCompletionResponse.Object
        public var systemFingerprint: String?
        public var usage: OpenAI.CompletionUsage?

        public init(id: String, choices: [OpenAI.CreateCompletionResponse.Choices], created: Int64, model: String, systemFingerprint: String? = nil, usage: OpenAI.CompletionUsage? = nil) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.object = .textCompletion
        }

        private init(
            id: String,
            choices: [OpenAI.CreateCompletionResponse.Choices],
            created: Int64,
            model: String,
            object: OpenAI.CreateCompletionResponse.Object,
            systemFingerprint: String?,
            usage: OpenAI.CompletionUsage?
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.object = object
            self.systemFingerprint = systemFingerprint
            self.usage = usage
        }
    }
}

extension OpenAI.CreateCompletionResponse.Choices.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "length": .length
            case "content_filter": .contentFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .length: "length"
        case .contentFilter: "content_filter"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateCompletionResponse.Choices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case length
        case contentFilter
        case other(String)
    }
}

extension OpenAI.CreateCompletionResponse.Choices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logprobs: Hashable, Sendable, JSON.Coded {
        public var textOffset: [Int64]?
        public var tokenLogprobs: [Double]?
        public var tokens: [String]?
        public var topLogprobs: [[String: Double]]?

        public init(textOffset: [Int64]? = nil, tokenLogprobs: [Double]? = nil, tokens: [String]? = nil, topLogprobs: [[String: Double]]? = nil) {
            self.textOffset = textOffset
            self.tokenLogprobs = tokenLogprobs
            self.tokens = tokens
            self.topLogprobs = topLogprobs
        }
    }
}

extension OpenAI.CreateCompletionResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.CreateCompletionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var text: String
        public var finishReason: OpenAI.CreateCompletionResponse.Choices.FinishReason?
        public var logprobs: OpenAI.CreateCompletionResponse.Choices.Logprobs?

        public init(index: Int64, text: String, finishReason: OpenAI.CreateCompletionResponse.Choices.FinishReason? = nil, logprobs: OpenAI.CreateCompletionResponse.Choices.Logprobs? = nil) {
            self.index = index
            self.text = text
            self.finishReason = finishReason
            self.logprobs = logprobs
        }
    }
}

extension OpenAI.CreateCompletionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textCompletion = "text_completion"
    }
}
