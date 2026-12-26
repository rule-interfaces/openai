public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaExperimentalReasoningParam: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenAI.BetaPersistentReasoningParam?

        public init(persistent: OpenAI.BetaPersistentReasoningParam? = nil) {
            self.persistent = persistent
        }
    }
}
