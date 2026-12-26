public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncrementalToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var add: [OpenAI.ConfigurationToolEntry]?
        public var remove: [OpenAI.ConfigurationToolRef]?

        public init(add: [OpenAI.ConfigurationToolEntry]? = nil, remove: [OpenAI.ConfigurationToolRef]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}
