public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: OpenAI.BetaResponseUsage.InputTokensDetails
        public var outputTokens: Int64
        public var outputTokensDetails: OpenAI.BetaResponseUsage.OutputTokensDetails
        public var totalTokens: Int64

        public init(
            inputTokens: Int64,
            inputTokensDetails: OpenAI.BetaResponseUsage.InputTokensDetails,
            outputTokens: Int64,
            outputTokensDetails: OpenAI.BetaResponseUsage.OutputTokensDetails,
            totalTokens: Int64
        ) {
            self.inputTokens = inputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokens = outputTokens
            self.outputTokensDetails = outputTokensDetails
            self.totalTokens = totalTokens
        }
    }
}

extension OpenAI.BetaResponseUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64
        public var cacheWriteTokens: Int64
        public var cacheWriteTokensDetails: OpenAI.BetaCacheWriteTokensDetails?

        public init(cachedTokens: Int64, cacheWriteTokens: Int64, cacheWriteTokensDetails: OpenAI.BetaCacheWriteTokensDetails? = nil) {
            self.cachedTokens = cachedTokens
            self.cacheWriteTokens = cacheWriteTokens
            self.cacheWriteTokensDetails = cacheWriteTokensDetails
        }
    }
}

extension OpenAI.BetaResponseUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64

        public init(reasoningTokens: Int64) {
            self.reasoningTokens = reasoningTokens
        }
    }
}
