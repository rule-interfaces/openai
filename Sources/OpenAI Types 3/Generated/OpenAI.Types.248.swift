public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaMCPToolCallError: Hashable, Sendable, JSON.Coded {
        indirect case betaMcpProtocolError(OpenAI.BetaMCPProtocolError)
        indirect case betaMcpToolExecutionError(OpenAI.BetaMCPToolExecutionError)
        indirect case betaHttpError(OpenAI.BetaHTTPError)
        case other(JSON)
    }
}

extension OpenAI.BetaMCPToolCallError {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp_protocol_error") { return .betaMcpProtocolError(try OpenAI.BetaMCPProtocolError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_error") { return .betaHttpError(try OpenAI.BetaHTTPError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_tool_execution_error") { return .betaMcpToolExecutionError(try OpenAI.BetaMCPToolExecutionError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaMcpProtocolError(let value): try OpenAI.BetaMCPProtocolError.coder.json(value)
                case .betaMcpToolExecutionError(let value): try OpenAI.BetaMCPToolExecutionError.coder.json(value)
                case .betaHttpError(let value): try OpenAI.BetaHTTPError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
