public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentReasoning: Hashable, Sendable, JSON.Coded {
        public let deadline: OpenAI.PersistentReasoning.Deadline

        public init() {
            self.deadline = ._24H
        }

        private init(deadline: OpenAI.PersistentReasoning.Deadline) {
            self.deadline = deadline
        }
    }
}

extension OpenAI.PersistentReasoning.Deadline {
    public var description: String { rawValue }
}

extension OpenAI.PersistentReasoning {
    public enum Deadline: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}
