public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var metadata: [String: String]
        public var createdAt: Int64

        public init(id: String, object: String, metadata: [String: String], createdAt: Int64) {
            self.id = id
            self.object = object
            self.metadata = metadata
            self.createdAt = createdAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedConversationResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool
        public var id: String

        public init(object: String, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmbeddingResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.Embedding]
        public var model: String
        public var object: String
        public var usage: OpenAI.CreateEmbeddingResponse.Usage

        public init(data: [OpenAI.Embedding], model: String, object: String, usage: OpenAI.CreateEmbeddingResponse.Usage) {
            self.data = data
            self.model = model
            self.object = object
            self.usage = usage
        }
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItemList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.EvalRunOutputItem]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.EvalRunOutputItem], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}
