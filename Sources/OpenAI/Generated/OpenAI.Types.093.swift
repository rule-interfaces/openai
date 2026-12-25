public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceTierFallbackConditionParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var threshold: Double
        public var sourceTier: String?

        public init(type: String, threshold: Double, sourceTier: String? = nil) {
            self.type = type
            self.threshold = threshold
            self.sourceTier = sourceTier
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertRuleFiltersParams: Hashable, Sendable, JSON.Coded {
        public var projectIds: [String]?
        public var models: [String]?
        public var serviceTiers: [OpenAI.AlertRuleFiltersParams.ServiceTiers]?
        public var observabilityTags: [String]?

        public init(projectIds: [String]? = nil, models: [String]? = nil, serviceTiers: [OpenAI.AlertRuleFiltersParams.ServiceTiers]? = nil, observabilityTags: [String]? = nil) {
            self.projectIds = projectIds
            self.models = models
            self.serviceTiers = serviceTiers
            self.observabilityTags = observabilityTags
        }
    }
}

extension OpenAI.AlertRuleFiltersParams {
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
    public struct AlertRuleNotificationsParams: Hashable, Sendable, JSON.Coded {
        public var webhook: OpenAI.WebhookParams?
        public var email: OpenAI.EmailParams?

        public init(webhook: OpenAI.WebhookParams? = nil, email: OpenAI.EmailParams? = nil) {
            self.webhook = webhook
            self.email = email
        }
    }
}
