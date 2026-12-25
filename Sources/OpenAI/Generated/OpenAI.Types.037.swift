public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var type: OpenAI.VoiceResource.TypeValue
        public var name: String
        public var createdAt: Int64
        public var prompt: String?

        public init(object: String, id: String, type: OpenAI.VoiceResource.TypeValue, name: String, createdAt: Int64, prompt: String? = nil) {
            self.object = object
            self.id = id
            self.type = type
            self.name = name
            self.createdAt = createdAt
            self.prompt = prompt
        }
    }
}

extension OpenAI.VoiceResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case audioSample
        case prompt
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "audio_sample": .audioSample
                case "prompt": .prompt
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .audioSample: "audio_sample"
            case .prompt: "prompt"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceDeletedResource: Hashable, Sendable, JSON.Coded {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBatchesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.Batch]
        public var hasMore: Bool
        public var object: String
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.Batch], hasMore: Bool, object: String, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchFileExpirationAfter: Hashable, Sendable, JSON.Coded {
        public var anchor: String
        public var seconds: Int64

        public init(anchor: String, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}
