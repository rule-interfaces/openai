public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPProtocolError: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MCPProtocolError.TypeValue
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .mcpProtocolError
        }

        private init(type: OpenAI.MCPProtocolError.TypeValue, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.MCPProtocolError.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MCPProtocolError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpProtocolError = "mcp_protocol_error"
    }
}
