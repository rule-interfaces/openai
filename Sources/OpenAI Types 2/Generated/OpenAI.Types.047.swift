public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceTierFallbackConditionParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ServiceTierFallbackConditionParams.TypeValue
        public var threshold: Double
        public var sourceTier: String?

        public init(threshold: Double, sourceTier: String? = nil) {
            self.threshold = threshold
            self.sourceTier = sourceTier
            self.type = .serviceTierFallbackRate
        }

        private init(type: OpenAI.ServiceTierFallbackConditionParams.TypeValue, threshold: Double, sourceTier: String?) {
            self.type = type
            self.threshold = threshold
            self.sourceTier = sourceTier
        }
    }
}

extension OpenAI.ServiceTierFallbackConditionParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ServiceTierFallbackConditionParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceTierFallbackRate = "service_tier_fallback_rate"
    }
}
