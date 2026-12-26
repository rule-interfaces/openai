public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionEnvironmentFailed: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionEnvironmentFailed.TypeValue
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
            self.type = .agentSessionEnvironmentFailed
        }

        private init(
            type: OpenAI.SessionEventAgentSessionEnvironmentFailed.TypeValue,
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

extension OpenAI.SessionEventAgentSessionEnvironmentFailed.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionEnvironmentFailed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionEnvironmentFailed = "agent.session.environment.failed"
    }
}
