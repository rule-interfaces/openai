public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionHistory: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var recentThreads: Int64?

        public init(enabled: Bool, recentThreads: Int64? = nil) {
            self.enabled = enabled
            self.recentThreads = recentThreads
        }
    }
}
