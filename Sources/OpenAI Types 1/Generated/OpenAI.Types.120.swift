public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionTriggerItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CompactionTriggerItemParam.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .compactionTrigger
        }

        private init(type: OpenAI.CompactionTriggerItemParam.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension OpenAI.CompactionTriggerItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CompactionTriggerItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compactionTrigger = "compaction_trigger"
    }
}
