public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var totalTokens: Int64
        public var outputTokens: Int64
        public var inputTokensDetails: OpenAI.ImageGenInputUsageDetails
        public var outputTokensDetails: OpenAI.ImageGenOutputTokensDetails?

        public init(inputTokens: Int64, totalTokens: Int64, outputTokens: Int64, inputTokensDetails: OpenAI.ImageGenInputUsageDetails, outputTokensDetails: OpenAI.ImageGenOutputTokensDetails? = nil) {
            self.inputTokens = inputTokens
            self.totalTokens = totalTokens
            self.outputTokens = outputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokensDetails = outputTokensDetails
        }
    }
}
