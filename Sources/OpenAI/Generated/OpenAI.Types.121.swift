public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranslationClientSecretCreateResponse: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64
        public var session: OpenAI.RealtimeTranslationSession

        public init(value: String, expiresAt: Int64, session: OpenAI.RealtimeTranslationSession) {
            self.value = value
            self.expiresAt = expiresAt
            self.session = session
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRunStepsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.RunStepObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.RunStepObject], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}
