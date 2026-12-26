public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionSummaryItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CompactionSummaryItemParam.TypeValue
        public var encryptedContent: String
        public var id: String?

        public init(encryptedContent: String, id: String? = nil) {
            self.encryptedContent = encryptedContent
            self.id = id
            self.type = .compaction
        }

        private init(type: OpenAI.CompactionSummaryItemParam.TypeValue, encryptedContent: String, id: String?) {
            self.type = type
            self.encryptedContent = encryptedContent
            self.id = id
        }
    }
}

extension OpenAI.CompactionSummaryItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CompactionSummaryItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
