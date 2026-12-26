public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitUtilizationCondition: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RateLimitUtilizationCondition.TypeValue
        public var threshold: Double
        public var metric: OpenAI.RateLimitUtilizationCondition.Metric
        public var consecutiveMinutes: Int64

        public init(threshold: Double, metric: OpenAI.RateLimitUtilizationCondition.Metric, consecutiveMinutes: Int64) {
            self.threshold = threshold
            self.metric = metric
            self.consecutiveMinutes = consecutiveMinutes
            self.type = .rateLimitUtilization
        }

        private init(type: OpenAI.RateLimitUtilizationCondition.TypeValue, threshold: Double, metric: OpenAI.RateLimitUtilizationCondition.Metric, consecutiveMinutes: Int64) {
            self.type = type
            self.threshold = threshold
            self.metric = metric
            self.consecutiveMinutes = consecutiveMinutes
        }
    }
}

extension OpenAI.RateLimitUtilizationCondition.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RateLimitUtilizationCondition.Metric {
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

extension OpenAI.RateLimitUtilizationCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimitUtilization = "rate_limit_utilization"
    }
}

extension OpenAI.RateLimitUtilizationCondition {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rpm
        case tpm
        case other(String)
    }
}
