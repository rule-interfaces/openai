public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceDeletedResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.VoiceDeletedResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .audioVoiceDeleted
        }

        private init(id: String, object: OpenAI.VoiceDeletedResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.VoiceDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.VoiceDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioVoiceDeleted = "audio.voice.deleted"
    }
}
