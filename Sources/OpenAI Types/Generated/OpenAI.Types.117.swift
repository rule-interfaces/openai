public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionBudgetReached: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionBudgetReached.TypeValue
        public var eventId: String
        public var session: OpenAI.SessionResource
        public var obfuscation: String?

        public init(eventId: String, session: OpenAI.SessionResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.session = session
            self.obfuscation = obfuscation
            self.type = .agentSessionBudgetReached
        }

        private init(type: OpenAI.SessionEventAgentSessionBudgetReached.TypeValue, eventId: String, session: OpenAI.SessionResource, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.session = session
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionBudgetReached.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionBudgetReached {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionBudgetReached = "agent.session.budget_reached"
    }
}
