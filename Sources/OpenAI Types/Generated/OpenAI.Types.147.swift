public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var replace: [OpenAI.ConfigurationToolEntry]

        public init(replace: [OpenAI.ConfigurationToolEntry]) {
            self.replace = replace
        }
    }
}
