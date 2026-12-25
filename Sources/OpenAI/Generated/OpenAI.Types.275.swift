public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorRateCondition: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var threshold: Double
        public var windowSeconds: Int64
        public var statusClass: OpenAI.ErrorRateCondition.StatusClass
        public var statusCodes: [Int64]?

        public init(type: String, threshold: Double, windowSeconds: Int64, statusClass: OpenAI.ErrorRateCondition.StatusClass, statusCodes: [Int64]? = nil) {
            self.type = type
            self.threshold = threshold
            self.windowSeconds = windowSeconds
            self.statusClass = statusClass
            self.statusCodes = statusCodes
        }
    }
}

extension OpenAI.ErrorRateCondition {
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
    public struct PromptCacheHitRateCondition: Hashable, Sendable, JSON.Coded {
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
    public struct RateLimitUtilizationCondition: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var threshold: Double
        public var metric: OpenAI.RateLimitUtilizationCondition.Metric
        public var consecutiveMinutes: Int64

        public init(type: String, threshold: Double, metric: OpenAI.RateLimitUtilizationCondition.Metric, consecutiveMinutes: Int64) {
            self.type = type
            self.threshold = threshold
            self.metric = metric
            self.consecutiveMinutes = consecutiveMinutes
        }
    }
}

extension OpenAI.RateLimitUtilizationCondition {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceTierFallbackCondition: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var threshold: Double
        public var sourceTier: String

        public init(type: String, threshold: Double, sourceTier: String) {
            self.type = type
            self.threshold = threshold
            self.sourceTier = sourceTier
        }
    }
}
