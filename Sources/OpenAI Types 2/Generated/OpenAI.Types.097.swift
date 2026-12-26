import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitsParam: Hashable, Sendable, JSON.Coded {
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64?

        public init(maxRequestsPer1Minute: Int64? = nil) {
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupCommandParam: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var cwd: String?

        public init(command: String, cwd: String? = nil) {
            self.command = command
            self.cwd = cwd
        }
    }
}
