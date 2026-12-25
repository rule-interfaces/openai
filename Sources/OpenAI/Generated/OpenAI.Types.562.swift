public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalItemInputImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String
        public var detail: String?

        public init(type: String, imageUrl: String, detail: String? = nil) {
            self.type = type
            self.imageUrl = imageUrl
            self.detail = detail
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var inputAudio: OpenAI.InputAudio.InputAudioValue

        public init(type: String, inputAudio: OpenAI.InputAudio.InputAudioValue) {
            self.type = type
            self.inputAudio = inputAudio
        }
    }
}

extension OpenAI.InputAudio.InputAudioValue {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case mp3
        case wav
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "mp3": .mp3
                case "wav": .wav
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .mp3: "mp3"
            case .wav: "wav"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.InputAudio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioValue: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: OpenAI.InputAudio.InputAudioValue.Format

        public init(data: String, format: OpenAI.InputAudio.InputAudioValue.Format) {
            self.data = data
            self.format = format
        }
    }
}
