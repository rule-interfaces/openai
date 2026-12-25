public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageEmbeddingsResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var inputTokens: Int64
        public var numModelRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(object: String, inputTokens: Int64, numModelRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, model: String? = nil) {
            self.object = object
            self.inputTokens = inputTokens
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageModerationsResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var inputTokens: Int64
        public var numModelRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(object: String, inputTokens: Int64, numModelRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, model: String? = nil) {
            self.object = object
            self.inputTokens = inputTokens
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageImagesResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var images: Int64
        public var numModelRequests: Int64
        public var source: String?
        public var size: String?
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(
            object: String,
            images: Int64,
            numModelRequests: Int64,
            source: String? = nil,
            size: String? = nil,
            projectId: String? = nil,
            userId: String? = nil,
            apiKeyId: String? = nil,
            model: String? = nil
        ) {
            self.object = object
            self.images = images
            self.numModelRequests = numModelRequests
            self.source = source
            self.size = size
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
        }
    }
}
