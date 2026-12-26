public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentReasoningParam: Hashable, Sendable, JSON.Coded {
        public let deadline: OpenAI.PersistentReasoningParam.Deadline

        public init() {
            self.deadline = ._24H
        }

        private init(deadline: OpenAI.PersistentReasoningParam.Deadline) {
            self.deadline = deadline
        }
    }
}

extension OpenAI.PersistentReasoningParam.Deadline {
    public var description: String { rawValue }
}

extension OpenAI.PersistentReasoningParam {
    public enum Deadline: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}
