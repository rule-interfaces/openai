public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum MCPToolCallError: Hashable, Sendable, JSON.Coded {
        indirect case mcpProtocolError(OpenAI.MCPProtocolError)
        indirect case mcpToolExecutionError(OpenAI.MCPToolExecutionError)
        indirect case httpError(OpenAI.HTTPError)
        case other(JSON)
    }
}

extension OpenAI.MCPToolCallError {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp_protocol_error") { return .mcpProtocolError(try OpenAI.MCPProtocolError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_error") { return .httpError(try OpenAI.HTTPError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_tool_execution_error") { return .mcpToolExecutionError(try OpenAI.MCPToolExecutionError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mcpProtocolError(let value): try OpenAI.MCPProtocolError.coder.json(value)
                case .mcpToolExecutionError(let value): try OpenAI.MCPToolExecutionError.coder.json(value)
                case .httpError(let value): try OpenAI.HTTPError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
