public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaExperimentalReasoning: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenAI.BetaPersistentReasoning

        public init(persistent: OpenAI.BetaPersistentReasoning) {
            self.persistent = persistent
        }
    }
}
