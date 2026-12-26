import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionRateLimits: Hashable, Sendable, JSON.Coded {
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64

        public init(maxRequestsPer1Minute: Int64) {
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticThreadTitlingParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
