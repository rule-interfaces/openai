public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionResource: Hashable, Sendable, JSON.Coded {
        public var async: Bool

        public init(async: Bool) {
            self.async = async
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalConfigResource: Hashable, Sendable, JSON.Coded {
        public var timeAwareness: Bool

        public init(timeAwareness: Bool) {
            self.timeAwareness = timeAwareness
        }
    }
}
