public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalConfigParam: Hashable, Sendable, JSON.Coded {
        public var timeAwareness: Bool?

        public init(timeAwareness: Bool? = nil) {
            self.timeAwareness = timeAwareness
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionParam: Hashable, Sendable, JSON.Coded {
        public var async: Bool?

        public init(async: Bool? = nil) {
            self.async = async
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalConfigOverridesParam: Hashable, Sendable, JSON.Coded {
        public var timeAwareness: Bool?

        public init(timeAwareness: Bool? = nil) {
            self.timeAwareness = timeAwareness
        }
    }
}
