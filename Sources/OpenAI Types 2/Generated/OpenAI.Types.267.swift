public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheComparisonResponseNotFoundDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody.TypeValue

        public init() {
            self.type = .comparisonResponseNotFound
        }

        private init(type: OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comparisonResponseNotFound = "comparison_response_not_found"
    }
}
