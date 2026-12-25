public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitUtilizationMeasurement: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Double
        public var threshold: Double
        public var metric: OpenAI.RateLimitUtilizationMeasurement.Metric
        public var rateLimitScope: String
        public var consecutiveMinutes: Int64

        public init(type: String, value: Double, threshold: Double, metric: OpenAI.RateLimitUtilizationMeasurement.Metric, rateLimitScope: String, consecutiveMinutes: Int64) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.metric = metric
            self.rateLimitScope = rateLimitScope
            self.consecutiveMinutes = consecutiveMinutes
        }
    }
}

extension OpenAI.RateLimitUtilizationMeasurement {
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
    public struct ServiceTierFallbackRateMeasurement: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Double
        public var threshold: Double
        public var sourceTier: String
        public var eligibleAttemptCount: Int64
        public var fallbackCount: Int64

        public init(type: String, value: Double, threshold: Double, sourceTier: String, eligibleAttemptCount: Int64, fallbackCount: Int64) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.sourceTier = sourceTier
            self.eligibleAttemptCount = eligibleAttemptCount
            self.fallbackCount = fallbackCount
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookParams: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailParams: Hashable, Sendable, JSON.Coded {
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
