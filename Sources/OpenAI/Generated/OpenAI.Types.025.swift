public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaModerationParam: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var policy: OpenAI.BetaModerationPolicyParam?

        public init(model: String, policy: OpenAI.BetaModerationPolicyParam? = nil) {
            self.model = model
            self.policy = policy
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContextManagementParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var compactThreshold: Int64?

        public init(type: String, compactThreshold: Int64? = nil) {
            self.type = type
            self.compactThreshold = compactThreshold
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMultiAgentParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxConcurrentSubagents: Int64?

        public init(enabled: Bool, maxConcurrentSubagents: Int64? = nil) {
            self.enabled = enabled
            self.maxConcurrentSubagents = maxConcurrentSubagents
        }
    }
}
