public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryStoreResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var name: String?
        public var metadata: [String: String]?

        public init(id: String, createdAt: Int64, name: String? = nil, metadata: [String: String]? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedHistoryStoreResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
        }
    }
}
