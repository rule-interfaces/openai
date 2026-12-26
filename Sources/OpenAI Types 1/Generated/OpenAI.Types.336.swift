public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenOutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var imageTokens: Int64
        public var textTokens: Int64

        public init(imageTokens: Int64, textTokens: Int64) {
            self.imageTokens = imageTokens
            self.textTokens = textTokens
        }
    }
}
