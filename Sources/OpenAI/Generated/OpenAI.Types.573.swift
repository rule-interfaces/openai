public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTransportConfigParamHttp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverUrl: String
        public var authorization: String?
        public var headers: [String: String]?

        public init(type: String, serverUrl: String, authorization: String? = nil, headers: [String: String]? = nil) {
            self.type = type
            self.serverUrl = serverUrl
            self.authorization = authorization
            self.headers = headers
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTransportConfigParamStdio: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var command: String
        public var cwd: String
        public var args: [String]?
        public var env: [String: String]?
        public var envVars: [String]?

        public init(type: String, command: String, cwd: String, args: [String]? = nil, env: [String: String]? = nil, envVars: [String]? = nil) {
            self.type = type
            self.command = command
            self.cwd = cwd
            self.args = args
            self.env = env
            self.envVars = envVars
        }
    }
}

extension OpenAI {
    public enum SessionTextParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.SessionInputTextParamInputText])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.SessionInputTextParamInputText.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.SessionInputTextParamInputText.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
