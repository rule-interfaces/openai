public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalStorageDeletedResource: Hashable, Sendable, JSON.Coded {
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
    public struct OrganizationSpendLimitResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var thresholdAmount: Int64
        public var currency: OpenAI.SpendLimitCurrency
        public var interval: OpenAI.SpendLimitInterval
        public var enforcement: OpenAI.SpendLimitEnforcement
        public var notificationChannel: OpenAI.EmailNotificationChannel

        public init(
            object: String,
            thresholdAmount: Int64,
            currency: OpenAI.SpendLimitCurrency,
            interval: OpenAI.SpendLimitInterval,
            enforcement: OpenAI.SpendLimitEnforcement,
            notificationChannel: OpenAI.EmailNotificationChannel
        ) {
            self.object = object
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.enforcement = enforcement
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSpendLimitDeletedResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool

        public init(object: String, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKeyExpiryPolicyResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var maxExpirySeconds: Int64?

        public init(object: String, maxExpirySeconds: Int64? = nil) {
            self.object = object
            self.maxExpirySeconds = maxExpirySeconds
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationWebhookEndpointListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OrganizationWebhookEndpointBody]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.OrganizationWebhookEndpointBody], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct OrganizationWebhookEndpointWithSecretResource: Hashable, Sendable, JSON.Coded {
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
