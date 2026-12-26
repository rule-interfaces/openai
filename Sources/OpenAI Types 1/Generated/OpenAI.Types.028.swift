public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalStoredCompletionsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalStoredCompletionsDataSourceConfig.TypeValue
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
            self.type = .storedCompletions
        }

        private init(type: OpenAI.CreateEvalStoredCompletionsDataSourceConfig.TypeValue, metadata: JSON?) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension OpenAI.CreateEvalStoredCompletionsDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalStoredCompletionsDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storedCompletions = "stored_completions"
    }
}
