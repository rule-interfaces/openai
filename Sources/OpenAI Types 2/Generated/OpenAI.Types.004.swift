public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenCountsResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.TokenCountsResource.Object
        public var inputTokens: Int64

        public init(inputTokens: Int64) {
            self.inputTokens = inputTokens
            self.object = .responseInputTokens
        }

        private init(object: OpenAI.TokenCountsResource.Object, inputTokens: Int64) {
            self.object = object
            self.inputTokens = inputTokens
        }
    }
}

extension OpenAI.TokenCountsResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.TokenCountsResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseInputTokens = "response.input_tokens"
    }
}
