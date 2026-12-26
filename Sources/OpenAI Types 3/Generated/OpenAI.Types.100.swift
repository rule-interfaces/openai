public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseAudioDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseAudioDeltaEvent.TypeValue
        public var sequenceNumber: Int64
        public var delta: String
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, delta: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.agent = agent
            self.type = .responseAudioDelta
        }

        private init(type: OpenAI.BetaResponseAudioDeltaEvent.TypeValue, sequenceNumber: Int64, delta: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseAudioDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseAudioDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioDelta = "response.audio.delta"
    }
}
