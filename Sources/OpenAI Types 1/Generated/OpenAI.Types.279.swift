public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetailsResource: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64
        public var cacheWriteTokens: Int64

        public init(cachedTokens: Int64, cacheWriteTokens: Int64) {
            self.cachedTokens = cachedTokens
            self.cacheWriteTokens = cacheWriteTokens
        }
    }
}
