public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseMCPCallArgumentsDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseMCPCallArgumentsDoneEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var arguments: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, arguments: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.arguments = arguments
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseMcpCallArgumentsDone
        }

        private init(type: OpenAI.BetaResponseMCPCallArgumentsDoneEvent.TypeValue, outputIndex: Int64, itemId: String, arguments: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.arguments = arguments
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseMCPCallArgumentsDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseMCPCallArgumentsDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallArgumentsDone = "response.mcp_call_arguments.done"
    }
}
