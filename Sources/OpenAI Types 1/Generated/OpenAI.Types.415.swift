public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogActorUser: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var email: String?

        public init(id: String? = nil, email: String? = nil) {
            self.id = id
            self.email = email
        }
    }
}
