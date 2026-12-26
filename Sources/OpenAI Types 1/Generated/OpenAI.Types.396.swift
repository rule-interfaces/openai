public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPToolExecutionError: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMCPToolExecutionError.TypeValue
        public var content: JSON

        public init(content: JSON) {
            self.content = content
            self.type = .mcpToolExecutionError
        }

        private init(type: OpenAI.BetaMCPToolExecutionError.TypeValue, content: JSON) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.BetaMCPToolExecutionError.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMCPToolExecutionError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolExecutionError = "mcp_tool_execution_error"
    }
}
