public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaLogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var bytes: [Int64]
        public var topLogprobs: [OpenAI.BetaTopLogProb]

        public init(token: String, logprob: Double, bytes: [Int64], topLogprobs: [OpenAI.BetaTopLogProb]) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
            self.topLogprobs = topLogprobs
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaDirectToolCallCaller: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramToolCallCaller: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callerId: String

        public init(type: String, callerId: String) {
            self.type = type
            self.callerId = callerId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchImageResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String
        public var sourceWebsiteUrl: String
        public var thumbnailUrl: String?
        public var caption: String?
        public var imageWidth: Int64?
        public var imageHeight: Int64?
        public var thumbnailWidth: Int64?
        public var thumbnailHeight: Int64?

        public init(
            type: String,
            imageUrl: String,
            sourceWebsiteUrl: String,
            thumbnailUrl: String? = nil,
            caption: String? = nil,
            imageWidth: Int64? = nil,
            imageHeight: Int64? = nil,
            thumbnailWidth: Int64? = nil,
            thumbnailHeight: Int64? = nil
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.sourceWebsiteUrl = sourceWebsiteUrl
            self.thumbnailUrl = thumbnailUrl
            self.caption = caption
            self.imageWidth = imageWidth
            self.imageHeight = imageHeight
            self.thumbnailWidth = thumbnailWidth
            self.thumbnailHeight = thumbnailHeight
        }
    }
}
