public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationParam: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var policy: OpenAI.ModerationPolicyParam?

        public init(model: String, policy: OpenAI.ModerationPolicyParam? = nil) {
            self.model = model
            self.policy = policy
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextManagementParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var compactThreshold: Int64?

        public init(type: String, compactThreshold: Int64? = nil) {
            self.type = type
            self.compactThreshold = compactThreshold
        }
    }
}
