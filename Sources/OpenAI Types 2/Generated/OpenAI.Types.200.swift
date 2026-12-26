public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheHitRateMeasurement: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PromptCacheHitRateMeasurement.TypeValue
        public var value: Double
        public var threshold: Double
        public var inputTokenCount: Int64
        public var cachedInputTokenCount: Int64

        public init(value: Double, threshold: Double, inputTokenCount: Int64, cachedInputTokenCount: Int64) {
            self.value = value
            self.threshold = threshold
            self.inputTokenCount = inputTokenCount
            self.cachedInputTokenCount = cachedInputTokenCount
            self.type = .promptCacheHitRate
        }

        private init(type: OpenAI.PromptCacheHitRateMeasurement.TypeValue, value: Double, threshold: Double, inputTokenCount: Int64, cachedInputTokenCount: Int64) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.inputTokenCount = inputTokenCount
            self.cachedInputTokenCount = cachedInputTokenCount
        }
    }
}

extension OpenAI.PromptCacheHitRateMeasurement.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheHitRateMeasurement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptCacheHitRate = "prompt_cache_hit_rate"
    }
}
