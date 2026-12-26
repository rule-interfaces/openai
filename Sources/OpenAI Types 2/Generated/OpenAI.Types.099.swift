public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryNoteResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var path: String
        public var content: String
        public var revision: Int64
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, path: String, content: String, revision: Int64, createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.path = path
            self.content = content
            self.revision = revision
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
