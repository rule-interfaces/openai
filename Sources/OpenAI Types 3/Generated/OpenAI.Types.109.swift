public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseCompactionCompactingStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseCompactionCompactingStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.agent = agent
            self.type = .responseCompactionCompacting
        }

        private init(type: OpenAI.BetaResponseCompactionCompactingStreamingEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseCompactionCompactingStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseCompactionCompactingStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCompactionCompacting = "response.compaction.compacting"
    }
}
