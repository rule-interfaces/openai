public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceTierFallbackRateMeasurement: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ServiceTierFallbackRateMeasurement.TypeValue
        public var value: Double
        public var threshold: Double
        public let sourceTier: OpenAI.ServiceTierFallbackRateMeasurement.SourceTier
        public var eligibleAttemptCount: Int64
        public var fallbackCount: Int64

        public init(value: Double, threshold: Double, eligibleAttemptCount: Int64, fallbackCount: Int64) {
            self.value = value
            self.threshold = threshold
            self.eligibleAttemptCount = eligibleAttemptCount
            self.fallbackCount = fallbackCount
            self.type = .serviceTierFallbackRate
            self.sourceTier = .fast
        }

        private init(
            type: OpenAI.ServiceTierFallbackRateMeasurement.TypeValue,
            value: Double,
            threshold: Double,
            sourceTier: OpenAI.ServiceTierFallbackRateMeasurement.SourceTier,
            eligibleAttemptCount: Int64,
            fallbackCount: Int64
        ) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.sourceTier = sourceTier
            self.eligibleAttemptCount = eligibleAttemptCount
            self.fallbackCount = fallbackCount
        }
    }
}

extension OpenAI.ServiceTierFallbackRateMeasurement.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ServiceTierFallbackRateMeasurement.SourceTier {
    public var description: String { rawValue }
}

extension OpenAI.ServiceTierFallbackRateMeasurement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceTierFallbackRate = "service_tier_fallback_rate"
    }
}

extension OpenAI.ServiceTierFallbackRateMeasurement {
    public enum SourceTier: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fast
    }
}
