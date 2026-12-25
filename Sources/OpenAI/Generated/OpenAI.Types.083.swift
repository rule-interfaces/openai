public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var deleted: Bool

        public init(object: String, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyListResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ProjectApiKey]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ProjectApiKey], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKey: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var redactedValue: String
        public var name: String
        public var createdAt: Int64
        public var status: OpenAI.ProjectApiKey.Status
        public var id: String
        public var ownerProjectAccess: OpenAI.ProjectApiKey.OwnerProjectAccess
        public var owner: OpenAI.ProjectApiKey.Owner
        public var spendLimit: OpenAI.ApiKeySpendLimitBody?
        public var deletedAt: Int64?
        public var expiresAt: Int64?
        public var lastUsedAt: Int64?

        public init(
            object: String,
            redactedValue: String,
            name: String,
            createdAt: Int64,
            status: OpenAI.ProjectApiKey.Status,
            id: String,
            ownerProjectAccess: OpenAI.ProjectApiKey.OwnerProjectAccess,
            owner: OpenAI.ProjectApiKey.Owner,
            spendLimit: OpenAI.ApiKeySpendLimitBody? = nil,
            deletedAt: Int64? = nil,
            expiresAt: Int64? = nil,
            lastUsedAt: Int64? = nil
        ) {
            self.object = object
            self.redactedValue = redactedValue
            self.name = name
            self.createdAt = createdAt
            self.status = status
            self.id = id
            self.ownerProjectAccess = ownerProjectAccess
            self.owner = owner
            self.spendLimit = spendLimit
            self.deletedAt = deletedAt
            self.expiresAt = expiresAt
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension OpenAI.ProjectApiKey.Owner {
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

extension OpenAI.ProjectApiKey {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case inactive
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "inactive": .inactive
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .inactive: "inactive"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ProjectApiKey {
    public enum OwnerProjectAccess: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case inactive
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "inactive": .inactive
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .inactive: "inactive"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ProjectApiKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.ProjectApiKey.Owner.TypeValue?
        public var user: OpenAI.ProjectApiKeyOwnerUser?
        public var serviceAccount: OpenAI.ProjectApiKeyOwnerServiceAccount?

        public init(type: OpenAI.ProjectApiKey.Owner.TypeValue? = nil, user: OpenAI.ProjectApiKeyOwnerUser? = nil, serviceAccount: OpenAI.ProjectApiKeyOwnerServiceAccount? = nil) {
            self.type = type
            self.user = user
            self.serviceAccount = serviceAccount
        }
    }
}
