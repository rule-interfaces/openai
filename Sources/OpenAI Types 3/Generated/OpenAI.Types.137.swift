public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseMCPCallArgumentsDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseMCPCallArgumentsDeltaEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var delta: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, delta: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseMcpCallArgumentsDelta
        }

        private init(type: OpenAI.BetaResponseMCPCallArgumentsDeltaEvent.TypeValue, outputIndex: Int64, itemId: String, delta: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseMCPCallArgumentsDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseMCPCallArgumentsDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallArgumentsDelta = "response.mcp_call_arguments.delta"
    }
}
