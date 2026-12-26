public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthAlertResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: OpenAI.HealthAlertResource.Object
        public var createdAt: Int64
        public var type: OpenAI.HealthAlertResource.TypeValue
        public var alertRuleId: String
        public var occurredAt: Int64
        public var dimensions: OpenAI.AlertDimensions
        public var window: OpenAI.AlertWindow
        public var measurement: OpenAI.HealthAlertResource.Measurement
        public var groupBy: [String]?

        public init(
            id: String,
            object: OpenAI.HealthAlertResource.Object,
            createdAt: Int64,
            type: OpenAI.HealthAlertResource.TypeValue,
            alertRuleId: String,
            occurredAt: Int64,
            dimensions: OpenAI.AlertDimensions,
            window: OpenAI.AlertWindow,
            measurement: OpenAI.HealthAlertResource.Measurement,
            groupBy: [String]? = nil
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.type = type
            self.alertRuleId = alertRuleId
            self.occurredAt = occurredAt
            self.dimensions = dimensions
            self.window = window
            self.measurement = measurement
            self.groupBy = groupBy
        }
    }
}

extension OpenAI.HealthAlertResource.Object {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "health.alert": .healthAlert
            case "service_health.alert": .serviceHealthAlert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthAlert: "health.alert"
        case .serviceHealthAlert: "service_health.alert"
        case .other(let value): value
        }
    }
}

extension OpenAI.HealthAlertResource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "triggered": .triggered
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .triggered: "triggered"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension OpenAI.HealthAlertResource.Measurement {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("service_tier_fallback_rate") && json["source_tier"] == .string("fast") {
                    return .serviceTierFallbackRateMeasurement(try OpenAI.ServiceTierFallbackRateMeasurement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("rate_limit_utilization") { return .rateLimitUtilizationMeasurement(try OpenAI.RateLimitUtilizationMeasurement.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error_rate") { return .errorRateMeasurement(try OpenAI.ErrorRateMeasurement.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("prompt_cache_hit_rate") { return .promptCacheHitRateMeasurement(try OpenAI.PromptCacheHitRateMeasurement.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .errorRateMeasurement(let value): try OpenAI.ErrorRateMeasurement.coder.json(value)
                case .promptCacheHitRateMeasurement(let value): try OpenAI.PromptCacheHitRateMeasurement.coder.json(value)
                case .rateLimitUtilizationMeasurement(let value): try OpenAI.RateLimitUtilizationMeasurement.coder.json(value)
                case .serviceTierFallbackRateMeasurement(let value): try OpenAI.ServiceTierFallbackRateMeasurement.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.HealthAlertResource {
    public enum Object: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthAlert
        case serviceHealthAlert
        case other(String)
    }
}

extension OpenAI.HealthAlertResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case triggered
        case resolved
        case other(String)
    }
}

extension OpenAI.HealthAlertResource {
    public enum Measurement: Hashable, Sendable, JSON.Coded {
        indirect case errorRateMeasurement(OpenAI.ErrorRateMeasurement)
        indirect case promptCacheHitRateMeasurement(OpenAI.PromptCacheHitRateMeasurement)
        indirect case rateLimitUtilizationMeasurement(OpenAI.RateLimitUtilizationMeasurement)
        indirect case serviceTierFallbackRateMeasurement(OpenAI.ServiceTierFallbackRateMeasurement)
        case other(JSON)
    }
}
