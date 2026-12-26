public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceConsentResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.VoiceConsentResource.Object
        public var id: String
        public var name: String
        public var language: String
        public var createdAt: Int64

        public init(id: String, name: String, language: String, createdAt: Int64) {
            self.id = id
            self.name = name
            self.language = language
            self.createdAt = createdAt
            self.object = .audioVoiceConsent
        }

        private init(object: OpenAI.VoiceConsentResource.Object, id: String, name: String, language: String, createdAt: Int64) {
            self.object = object
            self.id = id
            self.name = name
            self.language = language
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.VoiceConsentResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.VoiceConsentResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioVoiceConsent = "audio.voice_consent"
    }
}
