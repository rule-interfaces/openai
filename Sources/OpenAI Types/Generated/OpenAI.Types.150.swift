public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaIncrementalToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var add: [OpenAI.BetaConfigurationToolEntry]?
        public var remove: [OpenAI.BetaConfigurationToolRef]?

        public init(add: [OpenAI.BetaConfigurationToolEntry]? = nil, remove: [OpenAI.BetaConfigurationToolRef]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}
