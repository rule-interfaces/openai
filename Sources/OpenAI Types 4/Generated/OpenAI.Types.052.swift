public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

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
