public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranscriptionResponseVerboseJson: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var duration: Double
        public var text: String
        public var words: [OpenAI.TranscriptionWord]?
        public var segments: [OpenAI.TranscriptionSegment]?
        public var usage: OpenAI.TranscriptTextUsageDuration?

        public init(
            language: String,
            duration: Double,
            text: String,
            words: [OpenAI.TranscriptionWord]? = nil,
            segments: [OpenAI.TranscriptionSegment]? = nil,
            usage: OpenAI.TranscriptTextUsageDuration? = nil
        ) {
            self.language = language
            self.duration = duration
            self.text = text
            self.words = words
            self.segments = segments
            self.usage = usage
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranslationResponseJson: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranslationResponseVerboseJson: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var duration: Double
        public var text: String
        public var segments: [OpenAI.TranscriptionSegment]?

        public init(language: String, duration: Double, text: String, segments: [OpenAI.TranscriptionSegment]? = nil) {
            self.language = language
            self.duration = duration
            self.text = text
            self.segments = segments
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceConsentListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.VoiceConsentResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.VoiceConsentResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceConsentResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String
        public var language: String
        public var createdAt: Int64

        public init(object: String, id: String, name: String, language: String, createdAt: Int64) {
            self.object = object
            self.id = id
            self.name = name
            self.language = language
            self.createdAt = createdAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceConsentDeletedResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
