public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchUpdateFileOperation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var diff: String

        public init(type: String, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPListToolsTool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var inputSchema: JSON
        public var description: String?
        public var annotations: JSON?

        public init(name: String, inputSchema: JSON, description: String? = nil, annotations: JSON? = nil) {
            self.name = name
            self.inputSchema = inputSchema
            self.description = description
            self.annotations = annotations
        }
    }
}

extension OpenAI {
    public enum BetaMCPToolCallError: Hashable, Sendable, JSON.Coded {
        indirect case betaMCPProtocolError(OpenAI.BetaMCPProtocolError)
        indirect case betaMCPToolExecutionError(OpenAI.BetaMCPToolExecutionError)
        indirect case betaHTTPError(OpenAI.BetaHTTPError)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("mcp_protocol_error") { return .betaMCPProtocolError(try OpenAI.BetaMCPProtocolError.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("http_error") { return .betaHTTPError(try OpenAI.BetaHTTPError.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_tool_execution_error") { return .betaMCPToolExecutionError(try OpenAI.BetaMCPToolExecutionError.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaMCPProtocolError(let value): try OpenAI.BetaMCPProtocolError.coder.json(value)
                    case .betaMCPToolExecutionError(let value): try OpenAI.BetaMCPToolExecutionError.coder.json(value)
                    case .betaHTTPError(let value): try OpenAI.BetaHTTPError.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
