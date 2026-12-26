public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheUnavailableDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PromptCacheUnavailableDiagnosticsBody.TypeValue

        public init() {
            self.type = .unavailable
        }

        private init(type: OpenAI.PromptCacheUnavailableDiagnosticsBody.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.PromptCacheUnavailableDiagnosticsBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheUnavailableDiagnosticsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailable
    }
}
