public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MisalignmentSteer: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalReasoning: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenAI.PersistentReasoning

        public init(persistent: OpenAI.PersistentReasoning) {
            self.persistent = persistent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenToolUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var totalTokens: Int64
        public var outputTokens: Int64
        public var inputTokensDetails: OpenAI.ImageGenInputUsageDetails
        public var outputTokensDetails: OpenAI.ImageGenOutputTokensDetails?
        public var cachedTokens: Int64?
        public var cachedTokensDetails: OpenAI.CachedUsageDetails?

        public init(
            inputTokens: Int64,
            totalTokens: Int64,
            outputTokens: Int64,
            inputTokensDetails: OpenAI.ImageGenInputUsageDetails,
            outputTokensDetails: OpenAI.ImageGenOutputTokensDetails? = nil,
            cachedTokens: Int64? = nil,
            cachedTokensDetails: OpenAI.CachedUsageDetails? = nil
        ) {
            self.inputTokens = inputTokens
            self.totalTokens = totalTokens
            self.outputTokens = outputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokensDetails = outputTokensDetails
            self.cachedTokens = cachedTokens
            self.cachedTokensDetails = cachedTokensDetails
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchUsage: Hashable, Sendable, JSON.Coded {
        public var numRequests: Int64

        public init(numRequests: Int64) {
            self.numRequests = numRequests
        }
    }
}
