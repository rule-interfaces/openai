public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputAudio.TypeValue
        public var inputAudio: OpenAI.InputAudio.InputAudioValue

        public init(inputAudio: OpenAI.InputAudio.InputAudioValue) {
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(type: OpenAI.InputAudio.TypeValue, inputAudio: OpenAI.InputAudio.InputAudioValue) {
            self.type = type
            self.inputAudio = inputAudio
        }
    }
}

extension OpenAI.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputAudio.InputAudioValue.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp3": .mp3
            case "wav": .wav
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp3: "mp3"
        case .wav: "wav"
        case .other(let value): value
        }
    }
}

extension OpenAI.InputAudio.InputAudioValue {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp3
        case wav
        case other(String)
    }
}

extension OpenAI.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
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
