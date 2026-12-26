public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationPolicyParam: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.ModerationConfigParam?
        public var output: OpenAI.ModerationConfigParam?

        public init(input: OpenAI.ModerationConfigParam? = nil, output: OpenAI.ModerationConfigParam? = nil) {
            self.input = input
            self.output = output
        }
    }
}
