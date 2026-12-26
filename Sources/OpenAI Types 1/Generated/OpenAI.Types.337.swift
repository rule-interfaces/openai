public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenInputUsageDetails: Hashable, Sendable, JSON.Coded {
        public var textTokens: Int64
        public var imageTokens: Int64

        public init(textTokens: Int64, imageTokens: Int64) {
            self.textTokens = textTokens
            self.imageTokens = imageTokens
        }
    }
}
