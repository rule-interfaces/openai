public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenToolUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var totalTokens: Int64
        public var outputTokens: Int64
        public var inputTokensDetails: OpenAI.BetaImageGenInputUsageDetails
        public var outputTokensDetails: OpenAI.BetaImageGenOutputTokensDetails?
        public var cachedTokens: Int64?
        public var cachedTokensDetails: OpenAI.BetaCachedUsageDetails?

        public init(
            inputTokens: Int64,
            totalTokens: Int64,
            outputTokens: Int64,
            inputTokensDetails: OpenAI.BetaImageGenInputUsageDetails,
            outputTokensDetails: OpenAI.BetaImageGenOutputTokensDetails? = nil,
            cachedTokens: Int64? = nil,
            cachedTokensDetails: OpenAI.BetaCachedUsageDetails? = nil
        ) {
            self.inputTokens = inputTokens
            self.totalTokens = totalTokens
            self.outputTokens = outputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokensDetails = outputTokensDetails
            self.cachedTokens = cachedTokens
            self.cachedTokensDetails = cachedTokensDetails
        }
    }
}
