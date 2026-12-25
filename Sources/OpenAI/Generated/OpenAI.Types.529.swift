public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetResourceNewSession: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environment: OpenAI.AutomationEnvironmentResource
        public var input: [OpenAI.InputMessageResource2]
        public var vaultIds: [String]
        public var metadata: [String: String]
        public var agentId: String?
        public var agent: OpenAI.AutomationAgentConfigResource?

        public init(
            type: String,
            environment: OpenAI.AutomationEnvironmentResource,
            input: [OpenAI.InputMessageResource2],
            vaultIds: [String],
            metadata: [String: String],
            agentId: String? = nil,
            agent: OpenAI.AutomationAgentConfigResource? = nil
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetResourceExistingSession: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sessionId: String
        public var instructions: String

        public init(type: String, sessionId: String, instructions: String) {
            self.type = type
            self.sessionId = sessionId
            self.instructions = instructions
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCreatedByResourceDeveloper: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCreatedByResourceAgent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sessionId: String
        public var toolCallId: String

        public init(type: String, sessionId: String, toolCallId: String) {
            self.type = type
            self.sessionId = sessionId
            self.toolCallId = toolCallId
        }
    }
}
