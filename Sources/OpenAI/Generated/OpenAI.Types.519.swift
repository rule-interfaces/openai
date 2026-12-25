public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialOutputTextContentPartParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveAllowedServerEventParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var responseEvent: String?

        public init(type: String, responseEvent: String? = nil) {
            self.type = type
            self.responseEvent = responseEvent
        }
    }
}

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

extension OpenAI.AuditLogActorApiKey {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case serviceAccount
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "service_account": .serviceAccount
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .serviceAccount: "service_account"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCostAmountModel: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var currency: String

        public init(value: Double, currency: String) {
            self.value = value
            self.currency = currency
        }
    }
}
