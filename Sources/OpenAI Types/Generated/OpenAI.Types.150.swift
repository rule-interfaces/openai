public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReplaceToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var replace: [OpenAI.BetaConfigurationToolEntry]

        public init(replace: [OpenAI.BetaConfigurationToolEntry]) {
            self.replace = replace
        }
    }
}
