public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMessageItemResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var turnId: String
        public let type: OpenAI.AgentMessageItemResource.TypeValue
        public var senderAgentId: String
        public var recipientAgentId: String
        public var content: [OpenAI.AgentContentResource]

        public init(id: String, turnId: String, senderAgentId: String, recipientAgentId: String, content: [OpenAI.AgentContentResource]) {
            self.id = id
            self.turnId = turnId
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
            self.content = content
            self.type = .agentMessage
        }

        private init(id: String, turnId: String, type: OpenAI.AgentMessageItemResource.TypeValue, senderAgentId: String, recipientAgentId: String, content: [OpenAI.AgentContentResource]) {
            self.id = id
            self.turnId = turnId
            self.type = type
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
            self.content = content
        }
    }
}

extension OpenAI.AgentMessageItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentMessageItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentMessage = "agent_message"
    }
}
