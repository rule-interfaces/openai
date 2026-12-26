public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioTranscriptDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseAudioTranscriptDeltaEvent.TypeValue
        public var delta: String
        public var sequenceNumber: Int64

        public init(delta: String, sequenceNumber: Int64) {
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.type = .responseAudioTranscriptDelta
        }

        private init(type: OpenAI.ResponseAudioTranscriptDeltaEvent.TypeValue, delta: String, sequenceNumber: Int64) {
            self.type = type
            self.delta = delta
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseAudioTranscriptDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseAudioTranscriptDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioTranscriptDelta = "response.audio.transcript.delta"
    }
}
