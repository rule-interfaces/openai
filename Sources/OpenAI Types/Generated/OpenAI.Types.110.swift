public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetParamNewSession: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationTargetParamNewSession.TypeValue
        public var environment: OpenAI.EnvironmentParam
        public var input: [OpenAI.InputMessageParam]
        public var agent: OpenAI.SessionAgentConfigParam?
        public var agentId: String?
        public var vaultIds: [String]?
        public var metadata: [String: String]?

        public init(
            environment: OpenAI.EnvironmentParam,
            input: [OpenAI.InputMessageParam],
            agent: OpenAI.SessionAgentConfigParam? = nil,
            agentId: String? = nil,
            vaultIds: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.environment = environment
            self.input = input
            self.agent = agent
            self.agentId = agentId
            self.vaultIds = vaultIds
            self.metadata = metadata
            self.type = .newSession
        }

        private init(
            type: OpenAI.AutomationTargetParamNewSession.TypeValue,
            environment: OpenAI.EnvironmentParam,
            input: [OpenAI.InputMessageParam],
            agent: OpenAI.SessionAgentConfigParam?,
            agentId: String?,
            vaultIds: [String]?,
            metadata: [String: String]?
        ) {
            self.type = type
            self.environment = environment
            self.input = input
            self.agent = agent
            self.agentId = agentId
            self.vaultIds = vaultIds
            self.metadata = metadata
        }
    }
}

extension OpenAI.AutomationTargetParamNewSession.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationTargetParamNewSession {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case newSession = "new_session"
    }
}
