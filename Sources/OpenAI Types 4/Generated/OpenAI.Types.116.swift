public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimitEnforcement: Hashable, Sendable, JSON.Coded {
        public var status: OpenAI.SpendLimitEnforcementStatus

        public init(status: OpenAI.SpendLimitEnforcementStatus) {
            self.status = status
        }
    }
}
