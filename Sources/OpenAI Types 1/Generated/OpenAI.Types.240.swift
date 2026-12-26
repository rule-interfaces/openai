public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.TypeValue

        public init() {
            self.type = .comparisonResponseNotFound
        }

        private init(type: OpenAI.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comparisonResponseNotFound = "comparison_response_not_found"
    }
}
