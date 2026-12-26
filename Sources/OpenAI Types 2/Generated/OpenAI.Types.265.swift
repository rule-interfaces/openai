public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheMissDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PromptCacheMissDiagnosticsBody.TypeValue
        public var reason: OpenAI.PromptCacheMissDiagnosticsBody.Reason
        public var cacheMissedTokens: Int64
        public var comparisonReusableTokens: Int64?

        public init(reason: OpenAI.PromptCacheMissDiagnosticsBody.Reason, cacheMissedTokens: Int64, comparisonReusableTokens: Int64? = nil) {
            self.reason = reason
            self.cacheMissedTokens = cacheMissedTokens
            self.comparisonReusableTokens = comparisonReusableTokens
            self.type = .cacheMiss
        }

        private init(type: OpenAI.PromptCacheMissDiagnosticsBody.TypeValue, reason: OpenAI.PromptCacheMissDiagnosticsBody.Reason, cacheMissedTokens: Int64, comparisonReusableTokens: Int64?) {
            self.type = type
            self.reason = reason
            self.cacheMissedTokens = cacheMissedTokens
            self.comparisonReusableTokens = comparisonReusableTokens
        }
    }
}

extension OpenAI.PromptCacheMissDiagnosticsBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheMissDiagnosticsBody.Reason {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.PromptCacheMissDiagnosticsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheMiss = "cache_miss"
    }
}

extension OpenAI.PromptCacheMissDiagnosticsBody {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
    }
}
