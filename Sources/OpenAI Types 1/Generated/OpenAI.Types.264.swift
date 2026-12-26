public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenOutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var imageTokens: Int64
        public var textTokens: Int64

        public init(imageTokens: Int64, textTokens: Int64) {
            self.imageTokens = imageTokens
            self.textTokens = textTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenInputUsageDetails: Hashable, Sendable, JSON.Coded {
        public var textTokens: Int64
        public var imageTokens: Int64

        public init(textTokens: Int64, imageTokens: Int64) {
            self.textTokens = textTokens
            self.imageTokens = imageTokens
        }
    }
}
