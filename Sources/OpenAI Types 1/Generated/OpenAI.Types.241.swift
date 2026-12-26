public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPromptCacheUnavailableDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaPromptCacheUnavailableDiagnosticsBody.TypeValue

        public init() {
            self.type = .unavailable
        }

        private init(type: OpenAI.BetaPromptCacheUnavailableDiagnosticsBody.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaPromptCacheUnavailableDiagnosticsBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaPromptCacheUnavailableDiagnosticsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailable
    }
}
