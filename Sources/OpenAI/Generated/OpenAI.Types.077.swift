public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCSAMModerationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: String
        public var results: [OpenAI.CSAMModerationResult]

        public init(id: String, model: String, results: [OpenAI.CSAMModerationResult]) {
            self.id = id
            self.model = model
            self.results = results
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.AdminApiKey]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.AdminApiKey], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct AdminApiKeyCreateResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var redactedValue: String
        public var createdAt: Int64
        public var owner: OpenAI.AdminApiKeyCreateResponse.Owner
        public var value: String
        public var name: String?
        public var expiresAt: Int64?
        public var lastUsedAt: Int64?

        public init(
            object: String,
            id: String,
            redactedValue: String,
            createdAt: Int64,
            owner: OpenAI.AdminApiKeyCreateResponse.Owner,
            value: String,
            name: String? = nil,
            expiresAt: Int64? = nil,
            lastUsedAt: Int64? = nil
        ) {
            self.object = object
            self.id = id
            self.redactedValue = redactedValue
            self.createdAt = createdAt
            self.owner = owner
            self.value = value
            self.name = name
            self.expiresAt = expiresAt
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension OpenAI.AdminApiKeyCreateResponse {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminApiKey: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var redactedValue: String
        public var createdAt: Int64
        public var owner: OpenAI.AdminApiKey.Owner
        public var name: String?
        public var expiresAt: Int64?
        public var lastUsedAt: Int64?

        public init(object: String, id: String, redactedValue: String, createdAt: Int64, owner: OpenAI.AdminApiKey.Owner, name: String? = nil, expiresAt: Int64? = nil, lastUsedAt: Int64? = nil) {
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
