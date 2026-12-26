public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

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
    public struct ModerationParam: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var policy: OpenAI.ModerationPolicyParam?

        public init(model: String, policy: OpenAI.ModerationPolicyParam? = nil) {
            self.model = model
            self.policy = policy
        }
    }
}
