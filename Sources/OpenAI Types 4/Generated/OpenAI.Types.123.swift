public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseUsageResource: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: OpenAI.InputTokensDetailsResource
        public var outputTokens: Int64
        public var outputTokensDetails: OpenAI.OutputTokensDetailsResource
        public var totalTokens: Int64

        public init(inputTokens: Int64, inputTokensDetails: OpenAI.InputTokensDetailsResource, outputTokens: Int64, outputTokensDetails: OpenAI.OutputTokensDetailsResource, totalTokens: Int64) {
            self.inputTokens = inputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokens = outputTokens
            self.outputTokensDetails = outputTokensDetails
            self.totalTokens = totalTokens
        }
    }
}
