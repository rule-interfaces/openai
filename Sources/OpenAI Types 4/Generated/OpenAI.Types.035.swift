public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthAlertRuleResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.HealthAlertRuleResource.Object
        public var organizationId: String
        public var name: String
        public var enabled: Bool
        public var condition: OpenAI.HealthAlertRuleResource.Condition
        public var filters: OpenAI.AlertRuleFilters
        public var notifications: OpenAI.AlertRuleNotifications
        public var version: Int64
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(
            id: String,
            organizationId: String,
            name: String,
            enabled: Bool,
            condition: OpenAI.HealthAlertRuleResource.Condition,
            filters: OpenAI.AlertRuleFilters,
            notifications: OpenAI.AlertRuleNotifications,
            version: Int64,
            createdAt: Int64,
            updatedAt: Int64
        ) {
            self.id = id
            self.organizationId = organizationId
            self.name = name
            self.enabled = enabled
            self.condition = condition
            self.filters = filters
            self.notifications = notifications
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .healthAlertRule
        }

        private init(
            id: String,
            object: OpenAI.HealthAlertRuleResource.Object,
            organizationId: String,
            name: String,
            enabled: Bool,
            condition: OpenAI.HealthAlertRuleResource.Condition,
            filters: OpenAI.AlertRuleFilters,
            notifications: OpenAI.AlertRuleNotifications,
            version: Int64,
            createdAt: Int64,
            updatedAt: Int64
        ) {
            self.id = id
            self.object = object
            self.organizationId = organizationId
            self.name = name
            self.enabled = enabled
            self.condition = condition
            self.filters = filters
            self.notifications = notifications
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension OpenAI.HealthAlertRuleResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.HealthAlertRuleResource.Condition {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("service_tier_fallback_rate") && json["source_tier"] == .string("fast") {
                    return .serviceTierFallbackCondition(try OpenAI.ServiceTierFallbackCondition.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("error_rate") { return .errorRateCondition(try OpenAI.ErrorRateCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rate_limit_utilization") { return .rateLimitUtilizationCondition(try OpenAI.RateLimitUtilizationCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("prompt_cache_hit_rate") { return .promptCacheHitRateCondition(try OpenAI.PromptCacheHitRateCondition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .errorRateCondition(let value): try OpenAI.ErrorRateCondition.coder.json(value)
                case .promptCacheHitRateCondition(let value): try OpenAI.PromptCacheHitRateCondition.coder.json(value)
                case .rateLimitUtilizationCondition(let value): try OpenAI.RateLimitUtilizationCondition.coder.json(value)
                case .serviceTierFallbackCondition(let value): try OpenAI.ServiceTierFallbackCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.HealthAlertRuleResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case healthAlertRule = "health.alert_rule"
    }
}

extension OpenAI.HealthAlertRuleResource {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case errorRateCondition(OpenAI.ErrorRateCondition)
        indirect case promptCacheHitRateCondition(OpenAI.PromptCacheHitRateCondition)
        indirect case rateLimitUtilizationCondition(OpenAI.RateLimitUtilizationCondition)
        indirect case serviceTierFallbackCondition(OpenAI.ServiceTierFallbackCondition)
        case other(JSON)
    }
}
