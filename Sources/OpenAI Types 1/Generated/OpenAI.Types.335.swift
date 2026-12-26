public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPersistentReasoning: Hashable, Sendable, JSON.Coded {
        public let deadline: OpenAI.BetaPersistentReasoning.Deadline

        public init() {
            self.deadline = ._24H
        }

        private init(deadline: OpenAI.BetaPersistentReasoning.Deadline) {
            self.deadline = deadline
        }
    }
}

extension OpenAI.BetaPersistentReasoning.Deadline {
    public var description: String { rawValue }
}

extension OpenAI.BetaPersistentReasoning {
    public enum Deadline: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}
