public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheHitRateCondition: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PromptCacheHitRateCondition.TypeValue
        public var threshold: Double

        public init(threshold: Double) {
            self.threshold = threshold
            self.type = .promptCacheHitRate
        }

        private init(type: OpenAI.PromptCacheHitRateCondition.TypeValue, threshold: Double) {
            self.type = type
            self.threshold = threshold
        }
    }
}

extension OpenAI.PromptCacheHitRateCondition.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheHitRateCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptCacheHitRate = "prompt_cache_hit_rate"
    }
}
