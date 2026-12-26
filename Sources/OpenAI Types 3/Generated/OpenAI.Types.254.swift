public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartImage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionRequestMessageContentPartImage.TypeValue
        public var imageUrl: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(imageUrl: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.imageUrl = imageUrl
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .imageUrl
        }

        private init(
            type: OpenAI.ChatCompletionRequestMessageContentPartImage.TypeValue,
            imageUrl: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl.Detail {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case original
        case other(String)
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var detail: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl.Detail?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, detail: OpenAI.ChatCompletionRequestMessageContentPartImage.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}
