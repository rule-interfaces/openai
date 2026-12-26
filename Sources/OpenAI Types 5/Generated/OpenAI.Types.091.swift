public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnInProgress: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnInProgress.TypeValue
        public var eventId: String
        public var sessionId: String
        public var turnId: String
        public var turn: OpenAI.TurnResource
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, turnId: String, turn: OpenAI.TurnResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.turnId = turnId
            self.turn = turn
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnInProgress
        }

        private init(type: OpenAI.SessionEventAgentSessionTurnInProgress.TypeValue, eventId: String, sessionId: String, turnId: String, turn: OpenAI.TurnResource, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.turnId = turnId
            self.turn = turn
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnInProgress.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnInProgress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnInProgress = "agent.session.turn.in_progress"
    }
}
