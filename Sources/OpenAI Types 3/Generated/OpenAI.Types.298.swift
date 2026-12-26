public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum McpTransportResource: Hashable, Sendable, JSON.Coded {
        indirect case mcpTransportResourceHttp(OpenAI.McpTransportResourceHttp)
        indirect case mcpTransportResourceStdio(OpenAI.McpTransportResourceStdio)
        case other(JSON)
    }
}

extension OpenAI.McpTransportResource {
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
