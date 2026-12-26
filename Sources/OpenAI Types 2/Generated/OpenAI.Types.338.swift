public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolExecutionError: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MCPToolExecutionError.TypeValue
        public var content: JSON

        public init(content: JSON) {
            self.content = content
            self.type = .mcpToolExecutionError
        }

        private init(type: OpenAI.MCPToolExecutionError.TypeValue, content: JSON) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.MCPToolExecutionError.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MCPToolExecutionError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolExecutionError = "mcp_tool_execution_error"
    }
}
