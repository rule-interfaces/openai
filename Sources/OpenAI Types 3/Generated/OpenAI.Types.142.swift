public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseMCPListToolsCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseMCPListToolsCompletedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseMcpListToolsCompleted
        }

        private init(type: OpenAI.BetaResponseMCPListToolsCompletedEvent.TypeValue, itemId: String, outputIndex: Int64, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseMCPListToolsCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseMCPListToolsCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpListToolsCompleted = "response.mcp_list_tools.completed"
    }
}
