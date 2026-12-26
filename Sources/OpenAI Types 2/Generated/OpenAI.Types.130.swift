public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioTranscriptDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseAudioTranscriptDoneEvent.TypeValue
        public var sequenceNumber: Int64

        public init(sequenceNumber: Int64) {
            self.sequenceNumber = sequenceNumber
            self.type = .responseAudioTranscriptDone
        }

        private init(type: OpenAI.ResponseAudioTranscriptDoneEvent.TypeValue, sequenceNumber: Int64) {
            self.type = type
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseAudioTranscriptDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseAudioTranscriptDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioTranscriptDone = "response.audio.transcript.done"
    }
}
