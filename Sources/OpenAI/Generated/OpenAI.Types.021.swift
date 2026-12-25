public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenCountsResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var inputTokens: Int64

        public init(object: String, inputTokens: Int64) {
            self.object = object
            self.inputTokens = inputTokens
        }
    }
}
