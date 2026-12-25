public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionTokenLogprob: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var topLogprobs: [OpenAI.ChatCompletionTokenLogprob.TopLogprobs]
        public var bytes: [Int64]?

        public init(token: String, logprob: Double, topLogprobs: [OpenAI.ChatCompletionTokenLogprob.TopLogprobs], bytes: [Int64]? = nil) {
            self.token = token
            self.logprob = logprob
            self.topLogprobs = topLogprobs
            self.bytes = bytes
        }
    }
}

extension OpenAI.ChatCompletionTokenLogprob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogprobs: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var bytes: [Int64]?

        public init(token: String, logprob: Double, bytes: [Int64]? = nil) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionUsage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var completionTokensDetails: OpenAI.CompletionUsage.CompletionTokensDetails?
        public var promptTokensDetails: OpenAI.CompletionUsage.PromptTokensDetails?

        public init(
            completionTokens: Int64,
            promptTokens: Int64,
            totalTokens: Int64,
            completionTokensDetails: OpenAI.CompletionUsage.CompletionTokensDetails? = nil,
            promptTokensDetails: OpenAI.CompletionUsage.PromptTokensDetails? = nil
        ) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.completionTokensDetails = completionTokensDetails
            self.promptTokensDetails = promptTokensDetails
        }
    }
}

extension OpenAI.CompletionUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionTokensDetails: Hashable, Sendable, JSON.Coded {
        public var acceptedPredictionTokens: Int64?
        public var audioTokens: Int64?
        public var reasoningTokens: Int64?
        public var textTokens: Int64?
        public var rejectedPredictionTokens: Int64?

        public init(acceptedPredictionTokens: Int64? = nil, audioTokens: Int64? = nil, reasoningTokens: Int64? = nil, textTokens: Int64? = nil, rejectedPredictionTokens: Int64? = nil) {
            self.acceptedPredictionTokens = acceptedPredictionTokens
            self.audioTokens = audioTokens
            self.reasoningTokens = reasoningTokens
            self.textTokens = textTokens
            self.rejectedPredictionTokens = rejectedPredictionTokens
        }
    }
}

extension OpenAI.CompletionUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var cachedTokens: Int64?
        public var textTokens: Int64?
        public var imageTokens: Int64?
        public var cacheWriteTokens: Int64?

        public init(audioTokens: Int64? = nil, cachedTokens: Int64? = nil, textTokens: Int64? = nil, imageTokens: Int64? = nil, cacheWriteTokens: Int64? = nil) {
            self.audioTokens = audioTokens
            self.cachedTokens = cachedTokens
            self.textTokens = textTokens
            self.imageTokens = imageTokens
            self.cacheWriteTokens = cacheWriteTokens
        }
    }
}
