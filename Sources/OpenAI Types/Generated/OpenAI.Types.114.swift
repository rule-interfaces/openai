public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnItemAdded: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnItemAdded.TypeValue
        public var eventId: String
        public var sessionId: String
        public var item: OpenAI.SessionTurnItemResource
        public var turnId: String?
        public var outputIndex: Int64?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, item: OpenAI.SessionTurnItemResource, turnId: String? = nil, outputIndex: Int64? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.item = item
            self.turnId = turnId
            self.outputIndex = outputIndex
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnItemAdded
        }

        private init(
            type: OpenAI.SessionEventAgentSessionTurnItemAdded.TypeValue,
            eventId: String,
            sessionId: String,
            item: OpenAI.SessionTurnItemResource,
            turnId: String?,
            outputIndex: Int64?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.item = item
            self.turnId = turnId
            self.outputIndex = outputIndex
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnItemAdded.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnItemAdded {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnItemAdded = "agent.session.turn.item.added"
    }
}
