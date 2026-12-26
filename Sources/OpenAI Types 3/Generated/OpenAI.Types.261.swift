public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogActorSession: Hashable, Sendable, JSON.Coded {
        public var user: OpenAI.AuditLogActorUser?
        public var ipAddress: String?

        public init(user: OpenAI.AuditLogActorUser? = nil, ipAddress: String? = nil) {
            self.user = user
            self.ipAddress = ipAddress
        }
    }
}
