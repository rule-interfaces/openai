public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMisalignmentSteer: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchUsage: Hashable, Sendable, JSON.Coded {
        public var numRequests: Int64

        public init(numRequests: Int64) {
            self.numRequests = numRequests
        }
    }
}
