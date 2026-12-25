public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var metadata: [String: String]
        public var createdAt: Int64
        public var name: String?

        public init(id: String, object: String, metadata: [String: String], createdAt: Int64, name: String? = nil) {
            self.id = id
            self.object = object
            self.metadata = metadata
            self.createdAt = createdAt
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedVaultResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpointListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.WebhookEndpointBody]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.WebhookEndpointBody], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct WebhookEndpointWithSecretResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var name: String
        public var url: String
        public var eventTypes: [String]
        public var signingSecret: String
        public var signingSecretHint: String?
        public var updatedAt: Int64?

        public init(id: String, object: String, createdAt: Int64, name: String, url: String, eventTypes: [String], signingSecret: String, signingSecretHint: String? = nil, updatedAt: Int64? = nil) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
            self.signingSecret = signingSecret
            self.signingSecretHint = signingSecretHint
            self.updatedAt = updatedAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpointBody: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var name: String
        public var url: String
        public var eventTypes: [String]
        public var signingSecretHint: String?
        public var updatedAt: Int64?

        public init(id: String, object: String, createdAt: Int64, name: String, url: String, eventTypes: [String], signingSecretHint: String? = nil, updatedAt: Int64? = nil) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
            self.signingSecretHint = signingSecretHint
            self.updatedAt = updatedAt
        }
    }
}
