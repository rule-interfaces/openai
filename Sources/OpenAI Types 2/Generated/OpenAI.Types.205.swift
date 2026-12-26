public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceTierFallbackCondition: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ServiceTierFallbackCondition.TypeValue
        public var threshold: Double
        public let sourceTier: OpenAI.ServiceTierFallbackCondition.SourceTier

        public init(threshold: Double) {
            self.threshold = threshold
            self.type = .serviceTierFallbackRate
            self.sourceTier = .fast
        }

        private init(type: OpenAI.ServiceTierFallbackCondition.TypeValue, threshold: Double, sourceTier: OpenAI.ServiceTierFallbackCondition.SourceTier) {
            self.type = type
            self.threshold = threshold
            self.sourceTier = sourceTier
        }
    }
}

extension OpenAI.ServiceTierFallbackCondition.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ServiceTierFallbackCondition.SourceTier {
    public var description: String { rawValue }
}

extension OpenAI.ServiceTierFallbackCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceTierFallbackRate = "service_tier_fallback_rate"
    }
}

extension OpenAI.ServiceTierFallbackCondition {
    public enum SourceTier: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fast
    }
}
