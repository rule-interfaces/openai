public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalStoredCompletionsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalStoredCompletionsDataSourceConfig.TypeValue
        public var schema: JSON
        public var metadata: [String: String]?

        public init(schema: JSON, metadata: [String: String]? = nil) {
            self.schema = schema
            self.metadata = metadata
            self.type = .storedCompletions
        }

        private init(type: OpenAI.EvalStoredCompletionsDataSourceConfig.TypeValue, schema: JSON, metadata: [String: String]?) {
            self.type = type
            self.schema = schema
            self.metadata = metadata
        }
    }
}

extension OpenAI.EvalStoredCompletionsDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalStoredCompletionsDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storedCompletions = "stored_completions"
    }
}
