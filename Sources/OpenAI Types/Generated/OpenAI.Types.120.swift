public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnItemDone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnItemDone.TypeValue
        public var eventId: String
        public var sessionId: String
        public var outputIndex: Int64
        public var item: OpenAI.AgentOutputItemResource
        public var turnId: String?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, outputIndex: Int64, item: OpenAI.AgentOutputItemResource, turnId: String? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.outputIndex = outputIndex
            self.item = item
            self.turnId = turnId
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnItemDone
        }

        private init(
            type: OpenAI.SessionEventAgentSessionTurnItemDone.TypeValue,
            eventId: String,
            sessionId: String,
            outputIndex: Int64,
            item: OpenAI.AgentOutputItemResource,
            turnId: String?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.outputIndex = outputIndex
            self.item = item
            self.turnId = turnId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnItemDone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnItemDone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnItemDone = "agent.session.turn.item.done"
    }
}
