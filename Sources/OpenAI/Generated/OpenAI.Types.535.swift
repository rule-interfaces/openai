public import JSON
public import JSON_Macros

extension OpenAI {
    public enum McpTransportConfigParam: Hashable, Sendable, JSON.Coded {
        indirect case mcpTransportConfigParamHttp(OpenAI.McpTransportConfigParamHttp)
        indirect case mcpTransportConfigParamStdio(OpenAI.McpTransportConfigParamStdio)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("stdio") { return .mcpTransportConfigParamStdio(try OpenAI.McpTransportConfigParamStdio.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("http") { return .mcpTransportConfigParamHttp(try OpenAI.McpTransportConfigParamHttp.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .mcpTransportConfigParamHttp(let value): try OpenAI.McpTransportConfigParamHttp.coder.json(value)
                    case .mcpTransportConfigParamStdio(let value): try OpenAI.McpTransportConfigParamStdio.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionMessageParamUser: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.SessionMessageParamUser.Content
        public var type: String?

        public init(role: String, content: OpenAI.SessionMessageParamUser.Content, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI.SessionMessageParamUser {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputContentParam])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.InputContentParam.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.InputContentParam.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
