public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitUtilizationMeasurement: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RateLimitUtilizationMeasurement.TypeValue
        public var value: Double
        public var threshold: Double
        public var metric: OpenAI.RateLimitUtilizationMeasurement.Metric
        public var rateLimitScope: String
        public var consecutiveMinutes: Int64

        public init(value: Double, threshold: Double, metric: OpenAI.RateLimitUtilizationMeasurement.Metric, rateLimitScope: String, consecutiveMinutes: Int64) {
            self.value = value
            self.threshold = threshold
            self.metric = metric
            self.rateLimitScope = rateLimitScope
            self.consecutiveMinutes = consecutiveMinutes
            self.type = .rateLimitUtilization
        }

        private init(
            type: OpenAI.RateLimitUtilizationMeasurement.TypeValue,
            value: Double,
            threshold: Double,
            metric: OpenAI.RateLimitUtilizationMeasurement.Metric,
            rateLimitScope: String,
            consecutiveMinutes: Int64
        ) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.metric = metric
            self.rateLimitScope = rateLimitScope
            self.consecutiveMinutes = consecutiveMinutes
        }
    }
}

extension OpenAI.RateLimitUtilizationMeasurement.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RateLimitUtilizationMeasurement.Metric {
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

extension OpenAI.RateLimitUtilizationMeasurement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimitUtilization = "rate_limit_utilization"
    }
}

extension OpenAI.RateLimitUtilizationMeasurement {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rpm
        case tpm
        case other(String)
    }
}
