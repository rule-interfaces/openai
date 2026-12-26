public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionOutcomeCleared: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionOutcomeCleared.TypeValue
        public var eventId: String
        public var sessionId: String
        public var outcomeId: String
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, outcomeId: String, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.outcomeId = outcomeId
            self.obfuscation = obfuscation
            self.type = .agentSessionOutcomeCleared
        }

        private init(type: OpenAI.SessionEventAgentSessionOutcomeCleared.TypeValue, eventId: String, sessionId: String, outcomeId: String, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.outcomeId = outcomeId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionOutcomeCleared.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionOutcomeCleared {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionOutcomeCleared = "agent.session.outcome.cleared"
    }
}
