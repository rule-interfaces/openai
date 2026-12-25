public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthAlertRulePageResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.HealthAlertRuleResource]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.HealthAlertRuleResource], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorRateConditionParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var threshold: Double
        public var windowSeconds: Int64
        public var statusClass: OpenAI.ErrorRateConditionParams.StatusClass?
        public var statusCodes: [Int64]?

        public init(type: String, threshold: Double, windowSeconds: Int64, statusClass: OpenAI.ErrorRateConditionParams.StatusClass? = nil, statusCodes: [Int64]? = nil) {
            self.type = type
            self.threshold = threshold
            self.windowSeconds = windowSeconds
            self.statusClass = statusClass
            self.statusCodes = statusCodes
        }
    }
}

extension OpenAI.ErrorRateConditionParams {
    public enum StatusClass: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case all
        case _4Xx
        case _5Xx
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "all": .all
                case "4xx": ._4Xx
                case "5xx": ._5Xx
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .all: "all"
            case ._4Xx: "4xx"
            case ._5Xx: "5xx"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheHitRateConditionParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var threshold: Double

        public init(type: String, threshold: Double) {
            self.type = type
            self.threshold = threshold
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitUtilizationConditionParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metric: OpenAI.RateLimitUtilizationConditionParams.Metric
        public var threshold: Double?
        public var consecutiveMinutes: Int64?

        public init(type: String, metric: OpenAI.RateLimitUtilizationConditionParams.Metric, threshold: Double? = nil, consecutiveMinutes: Int64? = nil) {
            self.type = type
            self.metric = metric
            self.threshold = threshold
            self.consecutiveMinutes = consecutiveMinutes
        }
    }
}

extension OpenAI.RateLimitUtilizationConditionParams {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case rpm
        case tpm
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "rpm": .rpm
                case "tpm": .tpm
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .rpm: "rpm"
            case .tpm: "tpm"
            case .other(let value): value
            }
        }
    }
}
