public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKey: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectApiKey.Object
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
            self.object = .organizationProjectApiKey
        }

        private init(
            object: OpenAI.ProjectApiKey.Object,
            redactedValue: String,
            name: String,
            createdAt: Int64,
            status: OpenAI.ProjectApiKey.Status,
            id: String,
            ownerProjectAccess: OpenAI.ProjectApiKey.OwnerProjectAccess,
            owner: OpenAI.ProjectApiKey.Owner,
            spendLimit: OpenAI.ApiKeySpendLimitBody?,
            deletedAt: Int64?,
            expiresAt: Int64?,
            lastUsedAt: Int64?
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

extension OpenAI.ProjectApiKey.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectApiKey.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectApiKey.OwnerProjectAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectApiKey.Owner.TypeValue {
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

extension OpenAI.ProjectApiKey.Owner {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case serviceAccount
        case other(String)
    }
}

extension OpenAI.ProjectApiKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectApiKey = "organization.project.api_key"
    }
}

extension OpenAI.ProjectApiKey {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OpenAI.ProjectApiKey {
    public enum OwnerProjectAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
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
