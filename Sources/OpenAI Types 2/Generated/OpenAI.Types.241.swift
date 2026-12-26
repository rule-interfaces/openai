public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiAgentConfigResource: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxConcurrentSubagents: Int64?

        public init(enabled: Bool, maxConcurrentSubagents: Int64? = nil) {
            self.enabled = enabled
            self.maxConcurrentSubagents = maxConcurrentSubagents
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionBudgetControlResource: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var consumed: Int64?

        public init(limit: Int64? = nil, consumed: Int64? = nil) {
            self.limit = limit
            self.consumed = consumed
        }
    }
}
