public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum McpTransportConfigParam: Hashable, Sendable, JSON.Coded {
        indirect case mcpTransportConfigParamHttp(OpenAI.McpTransportConfigParamHttp)
        indirect case mcpTransportConfigParamStdio(OpenAI.McpTransportConfigParamStdio)
        case other(JSON)
    }
}

extension OpenAI.McpTransportConfigParam {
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
