public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertRuleFilters: Hashable, Sendable, JSON.Coded {
        public var projectIds: [String]
        public var models: [String]
        public var serviceTiers: [OpenAI.AlertRuleFilters.ServiceTiers]
        public var observabilityTags: [String]

        public init(projectIds: [String], models: [String], serviceTiers: [OpenAI.AlertRuleFilters.ServiceTiers], observabilityTags: [String]) {
            self.projectIds = projectIds
            self.models = models
            self.serviceTiers = serviceTiers
            self.observabilityTags = observabilityTags
        }
    }
}

extension OpenAI.AlertRuleFilters {
    public enum ServiceTiers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case `default`
        case priority
        case flex
        case scale
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "default": .`default`
                case "priority": .priority
                case "flex": .flex
                case "scale": .scale
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .`default`: "default"
            case .priority: "priority"
            case .flex: "flex"
            case .scale: "scale"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertRuleNotifications: Hashable, Sendable, JSON.Coded {
        public var webhook: OpenAI.Webhook
        public var email: OpenAI.Email

        public init(webhook: OpenAI.Webhook, email: OpenAI.Email) {
            self.webhook = webhook
            self.email = email
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateWebhookParams: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmailParams: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var orgOwners: Bool?
        public var projectOwners: Bool?
        public var addresses: [String]?

        public init(enabled: Bool? = nil, orgOwners: Bool? = nil, projectOwners: Bool? = nil, addresses: [String]? = nil) {
            self.enabled = enabled
            self.orgOwners = orgOwners
            self.projectOwners = projectOwners
            self.addresses = addresses
        }
    }
}
