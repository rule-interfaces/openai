public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalReasoningParam: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenAI.PersistentReasoningParam?

        public init(persistent: OpenAI.PersistentReasoningParam? = nil) {
            self.persistent = persistent
        }
    }
}
