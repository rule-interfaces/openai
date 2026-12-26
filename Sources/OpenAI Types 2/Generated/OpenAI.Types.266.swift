public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheHitDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PromptCacheHitDiagnosticsBody.TypeValue

        public init() {
            self.type = .cacheHit
        }

        private init(type: OpenAI.PromptCacheHitDiagnosticsBody.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.PromptCacheHitDiagnosticsBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheHitDiagnosticsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheHit = "cache_hit"
    }
}
