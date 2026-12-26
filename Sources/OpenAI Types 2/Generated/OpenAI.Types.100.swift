public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryStoreResource: Hashable, Sendable, JSON.Coded {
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
