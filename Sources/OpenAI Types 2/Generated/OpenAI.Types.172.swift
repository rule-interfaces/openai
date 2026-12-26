public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechAudioDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SpeechAudioDoneEvent.TypeValue
        public var usage: OpenAI.SpeechAudioDoneEvent.Usage

        public init(usage: OpenAI.SpeechAudioDoneEvent.Usage) {
            self.usage = usage
            self.type = .speechAudioDone
        }

        private init(type: OpenAI.SpeechAudioDoneEvent.TypeValue, usage: OpenAI.SpeechAudioDoneEvent.Usage) {
            self.type = type
            self.usage = usage
        }
    }
}

extension OpenAI.SpeechAudioDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SpeechAudioDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case speechAudioDone = "speech.audio.done"
    }
}

extension OpenAI.SpeechAudioDoneEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var totalTokens: Int64

        public init(inputTokens: Int64, outputTokens: Int64, totalTokens: Int64) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
        }
    }
}
