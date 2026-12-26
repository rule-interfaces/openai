import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageCompletionsResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageCompletionsResult.Object
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var numModelRequests: Int64
        public var completionWindow: OpenAI.UsageCompletionsResult.CompletionWindow?
        public var apiSource: OpenAI.UsageCompletionsResult.ApiSource?
        public var inputCachedTokens: Int64?
        public var inputCacheWriteTokens: Int64?
        @Named("input_cache_write_30m_tokens")
        public var inputCacheWrite30MTokens: Int64?
        @Named("input_cache_write_12h_tokens")
        public var inputCacheWrite12HTokens: Int64?
        public var inputUncachedTokens: Int64?
        public var inputTextTokens: Int64?
        public var outputTextTokens: Int64?
        public var inputCachedTextTokens: Int64?
        public var inputAudioTokens: Int64?
        public var inputCachedAudioTokens: Int64?
        public var outputAudioTokens: Int64?
        public var inputImageTokens: Int64?
        public var inputCachedImageTokens: Int64?
        public var outputImageTokens: Int64?
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?
        public var batch: Bool?
        public var serviceTier: String?

        public init(
            inputTokens: Int64,
            outputTokens: Int64,
            numModelRequests: Int64,
            completionWindow: OpenAI.UsageCompletionsResult.CompletionWindow? = nil,
            apiSource: OpenAI.UsageCompletionsResult.ApiSource? = nil,
            inputCachedTokens: Int64? = nil,
            inputCacheWriteTokens: Int64? = nil,
            inputCacheWrite30MTokens: Int64? = nil,
            inputCacheWrite12HTokens: Int64? = nil,
            inputUncachedTokens: Int64? = nil,
            inputTextTokens: Int64? = nil,
            outputTextTokens: Int64? = nil,
            inputCachedTextTokens: Int64? = nil,
            inputAudioTokens: Int64? = nil,
            inputCachedAudioTokens: Int64? = nil,
            outputAudioTokens: Int64? = nil,
            inputImageTokens: Int64? = nil,
            inputCachedImageTokens: Int64? = nil,
            outputImageTokens: Int64? = nil,
            projectId: String? = nil,
            userId: String? = nil,
            apiKeyId: String? = nil,
            model: String? = nil,
            batch: Bool? = nil,
            serviceTier: String? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.numModelRequests = numModelRequests
            self.completionWindow = completionWindow
            self.apiSource = apiSource
            self.inputCachedTokens = inputCachedTokens
            self.inputCacheWriteTokens = inputCacheWriteTokens
            self.inputCacheWrite30MTokens = inputCacheWrite30MTokens
            self.inputCacheWrite12HTokens = inputCacheWrite12HTokens
            self.inputUncachedTokens = inputUncachedTokens
            self.inputTextTokens = inputTextTokens
            self.outputTextTokens = outputTextTokens
            self.inputCachedTextTokens = inputCachedTextTokens
            self.inputAudioTokens = inputAudioTokens
            self.inputCachedAudioTokens = inputCachedAudioTokens
            self.outputAudioTokens = outputAudioTokens
            self.inputImageTokens = inputImageTokens
            self.inputCachedImageTokens = inputCachedImageTokens
            self.outputImageTokens = outputImageTokens
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.batch = batch
            self.serviceTier = serviceTier
            self.object = .organizationUsageCompletionsResult
        }

        private init(
            object: OpenAI.UsageCompletionsResult.Object,
            inputTokens: Int64,
            outputTokens: Int64,
            numModelRequests: Int64,
            completionWindow: OpenAI.UsageCompletionsResult.CompletionWindow?,
            apiSource: OpenAI.UsageCompletionsResult.ApiSource?,
            inputCachedTokens: Int64?,
            inputCacheWriteTokens: Int64?,
            inputCacheWrite30MTokens: Int64?,
            inputCacheWrite12HTokens: Int64?,
            inputUncachedTokens: Int64?,
            inputTextTokens: Int64?,
            outputTextTokens: Int64?,
            inputCachedTextTokens: Int64?,
            inputAudioTokens: Int64?,
            inputCachedAudioTokens: Int64?,
            outputAudioTokens: Int64?,
            inputImageTokens: Int64?,
            inputCachedImageTokens: Int64?,
            outputImageTokens: Int64?,
            projectId: String?,
            userId: String?,
            apiKeyId: String?,
            model: String?,
            batch: Bool?,
            serviceTier: String?
        ) {
            self.object = object
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.numModelRequests = numModelRequests
            self.completionWindow = completionWindow
            self.apiSource = apiSource
            self.inputCachedTokens = inputCachedTokens
            self.inputCacheWriteTokens = inputCacheWriteTokens
            self.inputCacheWrite30MTokens = inputCacheWrite30MTokens
            self.inputCacheWrite12HTokens = inputCacheWrite12HTokens
            self.inputUncachedTokens = inputUncachedTokens
            self.inputTextTokens = inputTextTokens
            self.outputTextTokens = outputTextTokens
            self.inputCachedTextTokens = inputCachedTextTokens
            self.inputAudioTokens = inputAudioTokens
            self.inputCachedAudioTokens = inputCachedAudioTokens
            self.outputAudioTokens = outputAudioTokens
            self.inputImageTokens = inputImageTokens
            self.inputCachedImageTokens = inputCachedImageTokens
            self.outputImageTokens = outputImageTokens
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.batch = batch
            self.serviceTier = serviceTier
        }
    }
}

extension OpenAI.UsageCompletionsResult.CompletionWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2h": ._2H
            case "8h": ._8H
            case "unlabeled": .unlabeled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2H: "2h"
        case ._8H: "8h"
        case .unlabeled: "unlabeled"
        case .other(let value): value
        }
    }
}

extension OpenAI.UsageCompletionsResult.ApiSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agents_api": .agentsApi
            case "unlabeled": .unlabeled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentsApi: "agents_api"
        case .unlabeled: "unlabeled"
        case .other(let value): value
        }
    }
}

extension OpenAI.UsageCompletionsResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageCompletionsResult {
    public enum CompletionWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2H
        case _8H
        case unlabeled
        case other(String)
    }
}

extension OpenAI.UsageCompletionsResult {
    public enum ApiSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentsApi
        case unlabeled
        case other(String)
    }
}

extension OpenAI.UsageCompletionsResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageCompletionsResult = "organization.usage.completions.result"
    }
}
