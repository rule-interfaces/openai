public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseAudioTranscriptDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseAudioTranscriptDeltaEvent.TypeValue
        public var delta: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(delta: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseAudioTranscriptDelta
        }

        private init(type: OpenAI.BetaResponseAudioTranscriptDeltaEvent.TypeValue, delta: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseAudioTranscriptDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseAudioTranscriptDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioTranscriptDelta = "response.audio.transcript.delta"
    }
}
