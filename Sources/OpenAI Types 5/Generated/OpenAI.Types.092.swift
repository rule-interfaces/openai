public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnCancelled: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnCancelled.TypeValue
        public var eventId: String
        public var sessionId: String
        public var turnId: String
        public var turn: OpenAI.TurnResource
        public var usage: OpenAI.TokenUsageResource?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, turnId: String, turn: OpenAI.TurnResource, usage: OpenAI.TokenUsageResource? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.turnId = turnId
            self.turn = turn
            self.usage = usage
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnCancelled
        }

        private init(
            type: OpenAI.SessionEventAgentSessionTurnCancelled.TypeValue,
            eventId: String,
            sessionId: String,
            turnId: String,
            turn: OpenAI.TurnResource,
            usage: OpenAI.TokenUsageResource?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.turnId = turnId
            self.turn = turn
            self.usage = usage
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnCancelled.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnCancelled {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnCancelled = "agent.session.turn.cancelled"
    }
}
