public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseAudioDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseAudioDoneEvent.TypeValue
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseAudioDone
        }

        private init(type: OpenAI.BetaResponseAudioDoneEvent.TypeValue, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseAudioDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseAudioDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioDone = "response.audio.done"
    }
}
