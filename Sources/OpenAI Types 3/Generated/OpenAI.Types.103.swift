public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseAudioTranscriptDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseAudioTranscriptDoneEvent.TypeValue
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseAudioTranscriptDone
        }

        private init(type: OpenAI.BetaResponseAudioTranscriptDoneEvent.TypeValue, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseAudioTranscriptDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseAudioTranscriptDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioTranscriptDone = "response.audio.transcript.done"
    }
}
