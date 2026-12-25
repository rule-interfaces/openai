public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceAutomations: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceMemory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?
        public var memoryStoreId: String?
        public var instructions: String?

        public init(type: String, storeId: String? = nil, memoryStoreId: String? = nil, instructions: String? = nil) {
            self.type = type
            self.storeId = storeId
            self.memoryStoreId = memoryStoreId
            self.instructions = instructions
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceHistory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?

        public init(type: String, storeId: String? = nil) {
            self.type = type
            self.storeId = storeId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportConfigParamHttp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverUrl: String
        public var headers: [String: String]?

        public init(type: String, serverUrl: String, headers: [String: String]? = nil) {
            self.type = type
            self.serverUrl = serverUrl
            self.headers = headers
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportConfigParamStdio: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var command: String
        public var cwd: String
        public var args: [String]?
        public var envVars: [String]?

        public init(type: String, command: String, cwd: String, args: [String]? = nil, envVars: [String]? = nil) {
            self.type = type
            self.command = command
            self.cwd = cwd
            self.args = args
            self.envVars = envVars
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentSkillResourceSkillReference: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var skillId: String
        public var version: String?

        public init(type: String, skillId: String, version: String? = nil) {
            self.type = type
            self.skillId = skillId
            self.version = version
        }
    }
}
