public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionEnvironmentReset: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionEnvironmentReset.TypeValue
        public var eventId: String
        public var sessionId: String
        public var environmentId: String
        public var resetCount: Int64
        public var turnId: String?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, environmentId: String, resetCount: Int64, turnId: String? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.environmentId = environmentId
            self.resetCount = resetCount
            self.turnId = turnId
            self.obfuscation = obfuscation
            self.type = .agentSessionEnvironmentReset
        }

        private init(
            type: OpenAI.SessionEventAgentSessionEnvironmentReset.TypeValue,
            eventId: String,
            sessionId: String,
            environmentId: String,
            resetCount: Int64,
            turnId: String?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.environmentId = environmentId
            self.resetCount = resetCount
            self.turnId = turnId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionEnvironmentReset.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionEnvironmentReset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionEnvironmentReset = "agent.session.environment.reset"
    }
}
