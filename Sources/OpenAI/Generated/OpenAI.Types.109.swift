public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationWebhookEndpointBody: Hashable, Sendable, JSON.Coded {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDeletedWebhookEndpointResource: Hashable, Sendable, JSON.Coded {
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
    public struct OrganizationWebhookEndpointTestResultResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var webhookEndpointId: String
        public var eventType: String
        public var statusCode: Int64
        public var success: Bool

        public init(object: String, webhookEndpointId: String, eventType: String, statusCode: Int64, success: Bool) {
            self.object = object
            self.webhookEndpointId = webhookEndpointId
            self.eventType = eventType
            self.statusCode = statusCode
            self.success = success
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationWebhookEventTypeListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [String]

        public init(object: String, data: [String]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypedOrganizationResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var createdAt: Int64
        public var personal: Bool
        public var title: String?
        public var name: String?
        public var description: String?

        public init(object: String, id: String, createdAt: Int64, personal: Bool, title: String? = nil, name: String? = nil, description: String? = nil) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.personal = personal
            self.title = title
            self.name = name
            self.description = description
        }
    }
}
