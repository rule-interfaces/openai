public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyOwnerUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String
        public var name: String
        public var createdAt: Int64
        public var role: String

        public init(id: String, email: String, name: String, createdAt: Int64, role: String) {
            self.id = id
            self.email = email
            self.name = name
            self.createdAt = createdAt
            self.role = role
        }
    }
}
