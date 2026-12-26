public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPromptCacheHitDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaPromptCacheHitDiagnosticsBody.TypeValue

        public init() {
            self.type = .cacheHit
        }

        private init(type: OpenAI.BetaPromptCacheHitDiagnosticsBody.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaPromptCacheHitDiagnosticsBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaPromptCacheHitDiagnosticsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheHit = "cache_hit"
    }
}
