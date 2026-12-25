public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccountDeleteResponse: Hashable, Sendable, JSON.Coded {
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
    public struct ServiceAccountApiKeyBody: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var value: String
        public var name: String
        public var createdAt: Int64
        public var id: String
        public var spendLimit: OpenAI.ApiKeySpendLimitBody?
        public var expiresAt: Int64?

        public init(object: String, value: String, name: String, createdAt: Int64, id: String, spendLimit: OpenAI.ApiKeySpendLimitBody? = nil, expiresAt: Int64? = nil) {
            self.object = object
            self.value = value
            self.name = name
            self.createdAt = createdAt
            self.id = id
            self.spendLimit = spendLimit
            self.expiresAt = expiresAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendAlertListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ProjectSpendAlert]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ProjectSpendAlert], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct SpendAlertNotificationChannel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var recipients: [String]
        public var subjectPrefix: String?

        public init(type: String, recipients: [String], subjectPrefix: String? = nil) {
            self.type = type
            self.recipients = recipients
            self.subjectPrefix = subjectPrefix
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendAlert: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var thresholdAmount: Int64
        public var currency: String
        public var interval: String
        public var notificationChannel: OpenAI.SpendAlertNotificationChannel

        public init(id: String, object: String, thresholdAmount: Int64, currency: String, interval: String, notificationChannel: OpenAI.SpendAlertNotificationChannel) {
            self.id = id
            self.object = object
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendAlertDeletedResource: Hashable, Sendable, JSON.Coded {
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
