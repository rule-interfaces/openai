public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseMCPCallInProgressEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseMCPCallInProgressEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.agent = agent
            self.type = .responseMcpCallInProgress
        }

        private init(type: OpenAI.BetaResponseMCPCallInProgressEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseMCPCallInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseMCPCallInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallInProgress = "response.mcp_call.in_progress"
    }
}
