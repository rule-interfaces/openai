public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts1.Organization.Projects.Health {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AlertRules: AlertRules.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                _ query: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery
            ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRulePageResource
            func create(projectId: String, _ request: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource
            func get(projectId: String, alertRuleId: String) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource
            func update(
                projectId: String,
                alertRuleId: String,
                _ request: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update
            ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource
            func delete(
                projectId: String,
                alertRuleId: String,
                _ query: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.DeleteQuery
            ) async throws(OpenAI.Failure) -> OpenAI.DeletedHealthAlertRuleResource
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.GetProjectIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "health/alert_rules"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "health/alert_rules"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.GetProjectIdAlertRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "health/alert_rules"
        \.alertRuleId
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "health/alert_rules"
        \.alertRuleId
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "health/alert_rules"
        \.alertRuleId
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.DeleteQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetProjectIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var type: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery.TypeValue?
        public var enabled: Bool?
        public var limit: Int64?
        public var page: String?

        public init(type: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery.TypeValue? = nil, enabled: Bool? = nil, limit: Int64? = nil, page: String? = nil) {
            self.type = type
            self.enabled = enabled
            self.limit = limit
            self.page = page
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var condition: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create.Condition
        public var enabled: Bool?
        public var filters: OpenAI.AlertRuleFiltersParams?
        public var notifications: OpenAI.AlertRuleNotificationsParams?

        public init(
            name: String,
            condition: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create.Condition,
            enabled: Bool? = nil,
            filters: OpenAI.AlertRuleFiltersParams? = nil,
            notifications: OpenAI.AlertRuleNotificationsParams? = nil
        ) {
            self.name = name
            self.condition = condition
            self.enabled = enabled
            self.filters = filters
            self.notifications = notifications
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expectedVersion: Int64
        public var name: String?
        public var enabled: Bool?
        public var condition: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update.Condition?
        public var filters: OpenAI.AlertRuleFiltersParams?
        public var notifications: OpenAI.UpdateAlertRuleNotificationsParams?

        public init(
            expectedVersion: Int64,
            name: String? = nil,
            enabled: Bool? = nil,
            condition: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update.Condition? = nil,
            filters: OpenAI.AlertRuleFiltersParams? = nil,
            notifications: OpenAI.UpdateAlertRuleNotificationsParams? = nil
        ) {
            self.expectedVersion = expectedVersion
            self.name = name
            self.enabled = enabled
            self.condition = condition
            self.filters = filters
            self.notifications = notifications
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expectedVersion: Int64

        public init(expectedVersion: Int64) {
            self.expectedVersion = expectedVersion
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case errorRate = "error_rate"
        case promptCacheHitRate = "prompt_cache_hit_rate"
        case rateLimitUtilization = "rate_limit_utilization"
        case serviceTierFallbackRate = "service_tier_fallback_rate"
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create.Condition {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("error_rate") { return .errorRateConditionParams(try OpenAI.ErrorRateConditionParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("prompt_cache_hit_rate") {
                    return .promptCacheHitRateConditionParams(try OpenAI.PromptCacheHitRateConditionParams.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("rate_limit_utilization") {
                    return .rateLimitUtilizationConditionParams(try OpenAI.RateLimitUtilizationConditionParams.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("service_tier_fallback_rate") {
                    return .serviceTierFallbackConditionParams(try OpenAI.ServiceTierFallbackConditionParams.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .errorRateConditionParams(let value): try OpenAI.ErrorRateConditionParams.coder.json(value)
                case .promptCacheHitRateConditionParams(let value): try OpenAI.PromptCacheHitRateConditionParams.coder.json(value)
                case .rateLimitUtilizationConditionParams(let value): try OpenAI.RateLimitUtilizationConditionParams.coder.json(value)
                case .serviceTierFallbackConditionParams(let value): try OpenAI.ServiceTierFallbackConditionParams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case errorRateConditionParams(OpenAI.ErrorRateConditionParams)
        indirect case promptCacheHitRateConditionParams(OpenAI.PromptCacheHitRateConditionParams)
        indirect case rateLimitUtilizationConditionParams(OpenAI.RateLimitUtilizationConditionParams)
        indirect case serviceTierFallbackConditionParams(OpenAI.ServiceTierFallbackConditionParams)
        case other(JSON)
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update.Condition {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("error_rate") { return .errorRateConditionParams(try OpenAI.ErrorRateConditionParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("prompt_cache_hit_rate") {
                    return .promptCacheHitRateConditionParams(try OpenAI.PromptCacheHitRateConditionParams.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("rate_limit_utilization") {
                    return .rateLimitUtilizationConditionParams(try OpenAI.RateLimitUtilizationConditionParams.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("service_tier_fallback_rate") {
                    return .serviceTierFallbackConditionParams(try OpenAI.ServiceTierFallbackConditionParams.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .errorRateConditionParams(let value): try OpenAI.ErrorRateConditionParams.coder.json(value)
                case .promptCacheHitRateConditionParams(let value): try OpenAI.PromptCacheHitRateConditionParams.coder.json(value)
                case .rateLimitUtilizationConditionParams(let value): try OpenAI.RateLimitUtilizationConditionParams.coder.json(value)
                case .serviceTierFallbackConditionParams(let value): try OpenAI.ServiceTierFallbackConditionParams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case errorRateConditionParams(OpenAI.ErrorRateConditionParams)
        indirect case promptCacheHitRateConditionParams(OpenAI.PromptCacheHitRateConditionParams)
        indirect case rateLimitUtilizationConditionParams(OpenAI.RateLimitUtilizationConditionParams)
        indirect case serviceTierFallbackConditionParams(OpenAI.ServiceTierFallbackConditionParams)
        case other(JSON)
    }
}
