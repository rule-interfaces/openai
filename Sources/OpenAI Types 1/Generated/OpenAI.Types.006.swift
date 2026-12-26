public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTokenCountsResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.BetaTokenCountsResource.Object
        public var inputTokens: Int64

        public init(inputTokens: Int64) {
            self.inputTokens = inputTokens
            self.object = .responseInputTokens
        }

        private init(object: OpenAI.BetaTokenCountsResource.Object, inputTokens: Int64) {
            self.object = object
            self.inputTokens = inputTokens
        }
    }
}

extension OpenAI.BetaTokenCountsResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.BetaTokenCountsResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseInputTokens = "response.input_tokens"
    }
}
