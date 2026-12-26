public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPersistentReasoningParam: Hashable, Sendable, JSON.Coded {
        public let deadline: OpenAI.BetaPersistentReasoningParam.Deadline

        public init() {
            self.deadline = ._24H
        }

        private init(deadline: OpenAI.BetaPersistentReasoningParam.Deadline) {
            self.deadline = deadline
        }
    }
}

extension OpenAI.BetaPersistentReasoningParam.Deadline {
    public var description: String { rawValue }
}

extension OpenAI.BetaPersistentReasoningParam {
    public enum Deadline: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}
