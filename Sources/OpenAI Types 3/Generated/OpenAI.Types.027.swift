public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmbeddingResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.Embedding]
        public var model: String
        public let object: OpenAI.CreateEmbeddingResponse.Object
        public var usage: OpenAI.CreateEmbeddingResponse.Usage

        public init(data: [OpenAI.Embedding], model: String, usage: OpenAI.CreateEmbeddingResponse.Usage) {
            self.data = data
            self.model = model
            self.usage = usage
            self.object = .list
        }

        private init(data: [OpenAI.Embedding], model: String, object: OpenAI.CreateEmbeddingResponse.Object, usage: OpenAI.CreateEmbeddingResponse.Usage) {
            self.data = data
            self.model = model
            self.object = object
            self.usage = usage
        }
    }
}

extension OpenAI.CreateEmbeddingResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.CreateEmbeddingResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension OpenAI.CreateEmbeddingResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var totalTokens: Int64

        public init(promptTokens: Int64, totalTokens: Int64) {
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
        }
    }
}
