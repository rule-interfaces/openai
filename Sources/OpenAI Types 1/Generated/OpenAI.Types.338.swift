public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCachedUsageDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTextTokens: Int64
        public var cachedImageTokens: Int64

        public init(cachedTextTokens: Int64, cachedImageTokens: Int64) {
            self.cachedTextTokens = cachedTextTokens
            self.cachedImageTokens = cachedImageTokens
        }
    }
}
