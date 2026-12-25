public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenToolUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var totalTokens: Int64
        public var outputTokens: Int64
        public var inputTokensDetails: OpenAI.BetaImageGenInputUsageDetails
        public var outputTokensDetails: OpenAI.BetaImageGenOutputTokensDetails?
        public var cachedTokens: Int64?
        public var cachedTokensDetails: OpenAI.BetaCachedUsageDetails?

        public init(
            inputTokens: Int64,
            totalTokens: Int64,
            outputTokens: Int64,
            inputTokensDetails: OpenAI.BetaImageGenInputUsageDetails,
            outputTokensDetails: OpenAI.BetaImageGenOutputTokensDetails? = nil,
            cachedTokens: Int64? = nil,
            cachedTokensDetails: OpenAI.BetaCachedUsageDetails? = nil
        ) {
            self.inputTokens = inputTokens
            self.totalTokens = totalTokens
            self.outputTokens = outputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokensDetails = outputTokensDetails
            self.cachedTokens = cachedTokens
            self.cachedTokensDetails = cachedTokensDetails
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchUsage: Hashable, Sendable, JSON.Coded {
        public var numRequests: Int64

        public init(numRequests: Int64) {
            self.numRequests = numRequests
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPromptCacheMissDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var reason: OpenAI.BetaPromptCacheMissDiagnosticsBody.Reason
        public var cacheMissedTokens: Int64
        public var comparisonReusableTokens: Int64?

        public init(type: String, reason: OpenAI.BetaPromptCacheMissDiagnosticsBody.Reason, cacheMissedTokens: Int64, comparisonReusableTokens: Int64? = nil) {
            self.type = type
            self.reason = reason
            self.cacheMissedTokens = cacheMissedTokens
            self.comparisonReusableTokens = comparisonReusableTokens
        }
    }
}

extension OpenAI.BetaPromptCacheMissDiagnosticsBody {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case modelChanged
        case promptCacheKeyChanged
        case toolsChanged
        case textFormatChanged
        case reasoningEffortChanged
        case verbosityChanged
        case contextCompacted
        case inputChanged
        case serviceTierChanged
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "model_changed": .modelChanged
                case "prompt_cache_key_changed": .promptCacheKeyChanged
                case "tools_changed": .toolsChanged
                case "text_format_changed": .textFormatChanged
                case "reasoning_effort_changed": .reasoningEffortChanged
                case "verbosity_changed": .verbosityChanged
                case "context_compacted": .contextCompacted
                case "input_changed": .inputChanged
                case "service_tier_changed": .serviceTierChanged
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .modelChanged: "model_changed"
            case .promptCacheKeyChanged: "prompt_cache_key_changed"
            case .toolsChanged: "tools_changed"
            case .textFormatChanged: "text_format_changed"
            case .reasoningEffortChanged: "reasoning_effort_changed"
            case .verbosityChanged: "verbosity_changed"
            case .contextCompacted: "context_compacted"
            case .inputChanged: "input_changed"
            case .serviceTierChanged: "service_tier_changed"
            case .other(let value): value
            }
        }
    }
}
