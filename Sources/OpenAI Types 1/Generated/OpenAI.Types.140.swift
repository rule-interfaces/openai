public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CompactionBody.TypeValue
        public var id: String
        public var encryptedContent: String
        public var createdBy: String?

        public init(id: String, encryptedContent: String, createdBy: String? = nil) {
            self.id = id
            self.encryptedContent = encryptedContent
            self.createdBy = createdBy
            self.type = .compaction
        }

        private init(type: OpenAI.CompactionBody.TypeValue, id: String, encryptedContent: String, createdBy: String?) {
            self.type = type
            self.id = id
            self.encryptedContent = encryptedContent
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.CompactionBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CompactionBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
