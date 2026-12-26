public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionEnvironmentDisconnected: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionEnvironmentDisconnected.TypeValue
        public var eventId: String
        public var sessionId: String
        public var environment: OpenAI.SessionEnvironmentStateResource
        public var turnId: String?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, environment: OpenAI.SessionEnvironmentStateResource, turnId: String? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.environment = environment
            self.turnId = turnId
            self.obfuscation = obfuscation
            self.type = .agentSessionEnvironmentDisconnected
        }

        private init(
            type: OpenAI.SessionEventAgentSessionEnvironmentDisconnected.TypeValue,
            eventId: String,
            sessionId: String,
            environment: OpenAI.SessionEnvironmentStateResource,
            turnId: String?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.environment = environment
            self.turnId = turnId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionEnvironmentDisconnected.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionEnvironmentDisconnected {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionEnvironmentDisconnected = "agent.session.environment.disconnected"
    }
}
