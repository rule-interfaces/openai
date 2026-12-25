public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalRequestKindResourceBrowserOriginAccess: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var origin: String
        public var reason: String?

        public init(type: String, origin: String, reason: String? = nil) {
            self.type = type
            self.origin = origin
            self.reason = reason
        }
    }
}

extension OpenAI {
    public enum McpTransportResource: Hashable, Sendable, JSON.Coded {
        indirect case mcpTransportResourceHttp(OpenAI.McpTransportResourceHttp)
        indirect case mcpTransportResourceStdio(OpenAI.McpTransportResourceStdio)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("stdio") { return .mcpTransportResourceStdio(try OpenAI.McpTransportResourceStdio.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("http") { return .mcpTransportResourceHttp(try OpenAI.McpTransportResourceHttp.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .mcpTransportResourceHttp(let value): try OpenAI.McpTransportResourceHttp.coder.json(value)
                    case .mcpTransportResourceStdio(let value): try OpenAI.McpTransportResourceStdio.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportResourceHttp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverUrl: String
        public var headers: [String: String]

        public init(type: String, serverUrl: String, headers: [String: String]) {
            self.type = type
            self.serverUrl = serverUrl
            self.headers = headers
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportResourceStdio: Hashable, Sendable, JSON.Coded {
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
