public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAudioSpeechesResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var characters: Int64
        public var numModelRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(object: String, characters: Int64, numModelRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, model: String? = nil) {
            self.object = object
            self.characters = characters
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
    public struct UsageAudioTranscriptionsResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var seconds: Int64
        public var numModelRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(object: String, seconds: Int64, numModelRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, model: String? = nil) {
            self.object = object
            self.seconds = seconds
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
    public struct UsageVectorStoresResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var usageBytes: Int64
        public var projectId: String?

        public init(object: String, usageBytes: Int64, projectId: String? = nil) {
            self.object = object
            self.usageBytes = usageBytes
            self.projectId = projectId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageCodeInterpreterSessionsResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var numSessions: Int64
        public var projectId: String?

        public init(object: String, numSessions: Int64, projectId: String? = nil) {
            self.object = object
            self.numSessions = numSessions
            self.projectId = projectId
        }
    }
}
