public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertWindow: Hashable, Sendable, JSON.Coded {
        public var startedAt: Int64
        public var endedAt: Int64

        public init(startedAt: Int64, endedAt: Int64) {
            self.startedAt = startedAt
            self.endedAt = endedAt
        }
    }
}
