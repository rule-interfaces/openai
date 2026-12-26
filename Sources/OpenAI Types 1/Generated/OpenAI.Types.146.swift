public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalStoredCompletionsSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalStoredCompletionsSource.TypeValue
        public var metadata: [String: String]?
        public var model: String?
        public var createdAfter: Int64?
        public var createdBefore: Int64?
        public var limit: Int64?

        public init(metadata: [String: String]? = nil, model: String? = nil, createdAfter: Int64? = nil, createdBefore: Int64? = nil, limit: Int64? = nil) {
            self.metadata = metadata
            self.model = model
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.limit = limit
            self.type = .storedCompletions
        }

        private init(type: OpenAI.EvalStoredCompletionsSource.TypeValue, metadata: [String: String]?, model: String?, createdAfter: Int64?, createdBefore: Int64?, limit: Int64?) {
            self.type = type
            self.metadata = metadata
            self.model = model
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.limit = limit
        }
    }
}

extension OpenAI.EvalStoredCompletionsSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalStoredCompletionsSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storedCompletions = "stored_completions"
    }
}
