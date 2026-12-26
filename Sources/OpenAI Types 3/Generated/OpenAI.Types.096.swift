public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaModerationPolicyParam: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.BetaModerationConfigParam?
        public var output: OpenAI.BetaModerationConfigParam?

        public init(input: OpenAI.BetaModerationConfigParam? = nil, output: OpenAI.BetaModerationConfigParam? = nil) {
            self.input = input
            self.output = output
        }
    }
}
