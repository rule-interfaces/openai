public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceConsentDeletedResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.VoiceConsentDeletedResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .audioVoiceConsent
        }

        private init(id: String, object: OpenAI.VoiceConsentDeletedResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.VoiceConsentDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.VoiceConsentDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioVoiceConsent = "audio.voice_consent"
    }
}
