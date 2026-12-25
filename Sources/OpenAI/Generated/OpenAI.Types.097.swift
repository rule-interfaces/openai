public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSpendAlert: Hashable, Sendable, JSON.Coded {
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
    public struct OrganizationSpendAlertDeletedResource: Hashable, Sendable, JSON.Coded {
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
    public struct UsageResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.UsageTimeBucket]
        public var hasMore: Bool
        public var nextPage: String?

        public init(object: String, data: [OpenAI.UsageTimeBucket], hasMore: Bool, nextPage: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDecisionsUsageResponseResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var hasMore: Bool
        public var data: [OpenAI.DecisionsUsageBucket]
        public var nextPage: String?

        public init(object: String, hasMore: Bool, data: [OpenAI.DecisionsUsageBucket], nextPage: String? = nil) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
            self.nextPage = nextPage
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRoleAssignment: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var user: OpenAI.User
        public var role: OpenAI.Role

        public init(object: String, user: OpenAI.User, role: OpenAI.Role) {
            self.object = object
            self.user = user
            self.role = role
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserListResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.User]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.User], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
