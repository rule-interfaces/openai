public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitUtilizationConditionParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RateLimitUtilizationConditionParams.TypeValue
        public var metric: OpenAI.RateLimitUtilizationConditionParams.Metric
        public var threshold: Double?
        public var consecutiveMinutes: Int64?

        public init(metric: OpenAI.RateLimitUtilizationConditionParams.Metric, threshold: Double? = nil, consecutiveMinutes: Int64? = nil) {
            self.metric = metric
            self.threshold = threshold
            self.consecutiveMinutes = consecutiveMinutes
            self.type = .rateLimitUtilization
        }

        private init(type: OpenAI.RateLimitUtilizationConditionParams.TypeValue, metric: OpenAI.RateLimitUtilizationConditionParams.Metric, threshold: Double?, consecutiveMinutes: Int64?) {
            self.type = type
            self.metric = metric
            self.threshold = threshold
            self.consecutiveMinutes = consecutiveMinutes
        }
    }
}

extension OpenAI.RateLimitUtilizationConditionParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RateLimitUtilizationConditionParams.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rpm": .rpm
            case "tpm": .tpm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rpm: "rpm"
        case .tpm: "tpm"
        case .other(let value): value
        }
    }
}

extension OpenAI.RateLimitUtilizationConditionParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimitUtilization = "rate_limit_utilization"
    }
}

extension OpenAI.RateLimitUtilizationConditionParams {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rpm
        case tpm
        case other(String)
    }
}
