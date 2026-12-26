public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetResourceNewSession: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationTargetResourceNewSession.TypeValue
        public var environment: OpenAI.AutomationEnvironmentResource
        public var input: [OpenAI.InputMessageResource2]
        public var vaultIds: [String]
        public var metadata: [String: String]
        public var agentId: String?
        public var agent: OpenAI.AutomationAgentConfigResource?

        public init(
            environment: OpenAI.AutomationEnvironmentResource,
            input: [OpenAI.InputMessageResource2],
            vaultIds: [String],
            metadata: [String: String],
            agentId: String? = nil,
            agent: OpenAI.AutomationAgentConfigResource? = nil
        ) {
            self.environment = environment
            self.input = input
            self.vaultIds = vaultIds
            self.metadata = metadata
            self.agentId = agentId
            self.agent = agent
            self.type = .newSession
        }

        private init(
            type: OpenAI.AutomationTargetResourceNewSession.TypeValue,
            environment: OpenAI.AutomationEnvironmentResource,
            input: [OpenAI.InputMessageResource2],
            vaultIds: [String],
            metadata: [String: String],
            agentId: String?,
            agent: OpenAI.AutomationAgentConfigResource?
        ) {
            self.type = type
            self.environment = environment
            self.input = input
            self.vaultIds = vaultIds
            self.metadata = metadata
            self.agentId = agentId
            self.agent = agent
        }
    }
}

extension OpenAI.AutomationTargetResourceNewSession.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationTargetResourceNewSession {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case newSession = "new_session"
    }
}
