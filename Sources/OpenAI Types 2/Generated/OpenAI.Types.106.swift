public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiAgentConfigCurrentParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxConcurrentSubagents: Int64?

        public init(enabled: Bool, maxConcurrentSubagents: Int64? = nil) {
            self.enabled = enabled
            self.maxConcurrentSubagents = maxConcurrentSubagents
        }
    }
}
