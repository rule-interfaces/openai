public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationEnvironmentResourceSelfHosted: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var workspaceDirectory: String
        public var capabilityDirectories: [String]
        public var environmentId: String?

        public init(type: String, workspaceDirectory: String, capabilityDirectories: [String], environmentId: String? = nil) {
            self.type = type
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
            self.environmentId = environmentId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputTextParamInputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionOutputTextParamOutputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTransportResourceHttp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverUrl: String

        public init(type: String, serverUrl: String) {
            self.type = type
            self.serverUrl = serverUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTransportResourceStdio: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var command: String
        public var args: [String]
        public var cwd: String
        public var envVars: [String]

        public init(type: String, command: String, args: [String], cwd: String, envVars: [String]) {
            self.type = type
            self.command = command
            self.args = args
            self.cwd = cwd
            self.envVars = envVars
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOauthTokenEndpointAuthResourceNone: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
