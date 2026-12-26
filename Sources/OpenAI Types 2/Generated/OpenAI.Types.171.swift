public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechAudioDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SpeechAudioDeltaEvent.TypeValue
        public var audio: String

        public init(audio: String) {
            self.audio = audio
            self.type = .speechAudioDelta
        }

        private init(type: OpenAI.SpeechAudioDeltaEvent.TypeValue, audio: String) {
            self.type = type
            self.audio = audio
        }
    }
}

extension OpenAI.SpeechAudioDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SpeechAudioDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case speechAudioDelta = "speech.audio.delta"
    }
}
