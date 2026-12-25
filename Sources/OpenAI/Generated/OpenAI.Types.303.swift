public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutomationParamsPeriodic: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var target: OpenAI.AutomationTargetParam
        public var expression: String
        public var timezone: String
        public var metadata: [String: String]?

        public init(type: String, name: String, target: OpenAI.AutomationTargetParam, expression: String, timezone: String, metadata: [String: String]? = nil) {
            self.type = type
            self.name = name
            self.target = target
            self.expression = expression
            self.timezone = timezone
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutomationParamsOnce: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var target: OpenAI.AutomationTargetParam
        public var runAt: Int64
        public var metadata: [String: String]?

        public init(type: String, name: String, target: OpenAI.AutomationTargetParam, runAt: Int64, metadata: [String: String]? = nil) {
            self.type = type
            self.name = name
            self.target = target
            self.runAt = runAt
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetParamNewSession: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environment: OpenAI.EnvironmentParam
        public var input: [OpenAI.InputMessageParam]
        public var agent: OpenAI.SessionAgentConfigParam?
        public var agentId: String?
        public var vaultIds: [String]?
        public var metadata: [String: String]?

        public init(
            type: String,
            environment: OpenAI.EnvironmentParam,
            input: [OpenAI.InputMessageParam],
            agent: OpenAI.SessionAgentConfigParam? = nil,
            agentId: String? = nil,
            vaultIds: [String]? = nil,
            metadata: [String: String]? = nil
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetParamExistingSession: Hashable, Sendable, JSON.Coded {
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
    public struct HostedEnvironmentFileParamFileId: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String
        public var path: String

        public init(type: String, fileId: String, path: String) {
            self.type = type
            self.fileId = fileId
            self.path = path
        }
    }
}
