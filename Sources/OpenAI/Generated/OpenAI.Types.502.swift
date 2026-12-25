public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachedUsageDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTextTokens: Int64
        public var cachedImageTokens: Int64

        public init(cachedTextTokens: Int64, cachedImageTokens: Int64) {
            self.cachedTextTokens = cachedTextTokens
            self.cachedImageTokens = cachedImageTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, imageUrl: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.imageUrl = imageUrl
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case low
        case high
        case original
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "low": .low
                case "high": .high
                case "original": .original
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .low: "low"
            case .high: "high"
            case .original: "original"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var detail: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl.Detail?

        public init(url: String, detail: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}
