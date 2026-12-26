public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.VoiceResource.Object
        public var id: String
        public var type: OpenAI.VoiceResource.TypeValue
        public var name: String
        public var createdAt: Int64
        public var prompt: String?

        public init(id: String, type: OpenAI.VoiceResource.TypeValue, name: String, createdAt: Int64, prompt: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
            self.createdAt = createdAt
            self.prompt = prompt
            self.object = .audioVoice
        }

        private init(object: OpenAI.VoiceResource.Object, id: String, type: OpenAI.VoiceResource.TypeValue, name: String, createdAt: Int64, prompt: String?) {
            self.object = object
            self.id = id
            self.type = type
            self.name = name
            self.createdAt = createdAt
            self.prompt = prompt
        }
    }
}

extension OpenAI.VoiceResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.VoiceResource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio_sample": .audioSample
            case "prompt": .prompt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audioSample: "audio_sample"
        case .prompt: "prompt"
        case .other(let value): value
        }
    }
}

extension OpenAI.VoiceResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioVoice = "audio.voice"
    }
}

extension OpenAI.VoiceResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioSample
        case prompt
        case other(String)
    }
}
