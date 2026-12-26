public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupResourceWithSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var isScimManaged: Bool

        public init(id: String, name: String, createdAt: Int64, isScimManaged: Bool) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.isScimManaged = isScimManaged
        }
    }
}
