public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionDeleted: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var deleted: Bool

        public init(object: String, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var choices: [OpenAI.CreateCompletionResponse.Choices]
        public var created: Int64
        public var model: String
        public var object: String
        public var systemFingerprint: String?
        public var usage: OpenAI.CompletionUsage?

        public init(
            id: String,
            choices: [OpenAI.CreateCompletionResponse.Choices],
            created: Int64,
            model: String,
            object: String,
            systemFingerprint: String? = nil,
            usage: OpenAI.CompletionUsage? = nil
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

extension OpenAI.CreateCompletionResponse.Choices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case stop
        case length
        case contentFilter
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "stop": .stop
                case "length": .length
                case "content_filter": .contentFilter
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .stop: "stop"
            case .length: "length"
            case .contentFilter: "content_filter"
            case .other(let value): value
            }
        }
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerFileListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ContainerFileResource]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.ContainerFileResource], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}
