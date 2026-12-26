public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogActorApiKey: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: OpenAI.AuditLogActorApiKey.TypeValue?
        public var user: OpenAI.AuditLogActorUser?
        public var serviceAccount: OpenAI.AuditLogActorServiceAccount?

        public init(id: String? = nil, type: OpenAI.AuditLogActorApiKey.TypeValue? = nil, user: OpenAI.AuditLogActorUser? = nil, serviceAccount: OpenAI.AuditLogActorServiceAccount? = nil) {
            self.id = id
            self.type = type
            self.user = user
            self.serviceAccount = serviceAccount
        }
    }
}

extension OpenAI.AuditLogActorApiKey.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "service_account": .serviceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .serviceAccount: "service_account"
        case .other(let value): value
        }
    }
}

extension OpenAI.AuditLogActorApiKey {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case serviceAccount
        case other(String)
    }
}
