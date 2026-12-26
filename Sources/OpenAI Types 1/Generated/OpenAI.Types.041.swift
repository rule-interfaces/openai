public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminApiKey: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.AdminApiKey.Object
        public var id: String
        public var redactedValue: String
        public var createdAt: Int64
        public var owner: OpenAI.AdminApiKey.Owner
        public var name: String?
        public var expiresAt: Int64?
        public var lastUsedAt: Int64?

        public init(id: String, redactedValue: String, createdAt: Int64, owner: OpenAI.AdminApiKey.Owner, name: String? = nil, expiresAt: Int64? = nil, lastUsedAt: Int64? = nil) {
            self.id = id
            self.redactedValue = redactedValue
            self.createdAt = createdAt
            self.owner = owner
            self.name = name
            self.expiresAt = expiresAt
            self.lastUsedAt = lastUsedAt
            self.object = .organizationAdminApiKey
        }

        private init(object: OpenAI.AdminApiKey.Object, id: String, redactedValue: String, createdAt: Int64, owner: OpenAI.AdminApiKey.Owner, name: String?, expiresAt: Int64?, lastUsedAt: Int64?) {
            self.object = object
            self.id = id
            self.redactedValue = redactedValue
            self.createdAt = createdAt
            self.owner = owner
            self.name = name
            self.expiresAt = expiresAt
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension OpenAI.AdminApiKey.Object {
    public var description: String { rawValue }
}

extension OpenAI.AdminApiKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationAdminApiKey = "organization.admin_api_key"
    }
}

extension OpenAI.AdminApiKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var object: String?
        public var id: String?
        public var name: String?
        public var createdAt: Int64?
        public var role: String?

        public init(type: String? = nil, object: String? = nil, id: String? = nil, name: String? = nil, createdAt: Int64? = nil, role: String? = nil) {
            self.type = type
            self.object = object
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.role = role
        }
    }
}
