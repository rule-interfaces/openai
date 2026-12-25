public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUserListResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ProjectUser]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ProjectUser], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct ProjectUser: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var role: String
        public var addedAt: Int64
        public var name: String?
        public var email: String?

        public init(object: String, id: String, role: String, addedAt: Int64, name: String? = nil, email: String? = nil) {
            self.object = object
            self.id = id
            self.role = role
            self.addedAt = addedAt
            self.name = name
            self.email = email
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUserDeleteResponse: Hashable, Sendable, JSON.Coded {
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
    public struct ProjectTextWatermarkingResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var source: OpenAI.ProjectTextWatermarkingResource.Source
        public var enabledModelIds: [String]

        public init(object: String, source: OpenAI.ProjectTextWatermarkingResource.Source, enabledModelIds: [String]) {
            self.object = object
            self.source = source
            self.enabledModelIds = enabledModelIds
        }
    }
}

extension OpenAI.ProjectTextWatermarkingResource {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case organizationDefault
        case projectOverride
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "organization_default": .organizationDefault
                case "project_override": .projectOverride
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .organizationDefault: "organization_default"
            case .projectOverride: "project_override"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendLimitResource: Hashable, Sendable, JSON.Coded {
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
