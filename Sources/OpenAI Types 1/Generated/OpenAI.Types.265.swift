public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesUsage: Hashable, Sendable, JSON.Coded {
        public var totalTokens: Int64
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var inputTokensDetails: OpenAI.ImagesUsage.InputTokensDetails

        public init(totalTokens: Int64, inputTokens: Int64, outputTokens: Int64, inputTokensDetails: OpenAI.ImagesUsage.InputTokensDetails) {
            self.totalTokens = totalTokens
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.inputTokensDetails = inputTokensDetails
        }
    }
}

extension OpenAI.ImagesUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var textTokens: Int64
        public var imageTokens: Int64

        public init(textTokens: Int64, imageTokens: Int64) {
            self.textTokens = textTokens
            self.imageTokens = imageTokens
        }
    }
}
