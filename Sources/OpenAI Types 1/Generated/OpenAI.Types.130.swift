public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRequestCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var completed: Int64
        public var failed: Int64

        public init(total: Int64, completed: Int64, failed: Int64) {
            self.total = total
            self.completed = completed
            self.failed = failed
        }
    }
}
