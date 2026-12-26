public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalReasoning: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenAI.PersistentReasoning

        public init(persistent: OpenAI.PersistentReasoning) {
            self.persistent = persistent
        }
    }
}
