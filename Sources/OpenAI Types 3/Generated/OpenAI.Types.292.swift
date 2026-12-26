public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMCPRequireApprovalFilterParam: Hashable, Sendable, JSON.Coded {
        public var always: OpenAI.LiveMCPToolFilterParam?
        public var never: OpenAI.LiveMCPToolFilterParam?

        public init(always: OpenAI.LiveMCPToolFilterParam? = nil, never: OpenAI.LiveMCPToolFilterParam? = nil) {
            self.always = always
            self.never = never
        }
    }
}
