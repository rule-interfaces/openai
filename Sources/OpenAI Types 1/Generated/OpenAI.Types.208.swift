import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCacheWriteTokensDetails: Hashable, Sendable, JSON.Coded {
        @Named("ttl_30m_tokens")
        public var ttl30MTokens: Int64
        @Named("ttl_12h_tokens")
        public var ttl12HTokens: Int64

        public init(ttl30MTokens: Int64, ttl12HTokens: Int64) {
            self.ttl30MTokens = ttl30MTokens
            self.ttl12HTokens = ttl12HTokens
        }
    }
}
