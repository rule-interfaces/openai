public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpApprovalRequestResourceMcpToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpApprovalRequestResourceMcpToolCall.TypeValue
        public var serverLabel: String
        public var message: String
        public var name: String?
        public var arguments: JSON?

        public init(serverLabel: String, message: String, name: String? = nil, arguments: JSON? = nil) {
            self.serverLabel = serverLabel
            self.message = message
            self.name = name
            self.arguments = arguments
            self.type = .mcpToolCall
        }

        private init(type: OpenAI.McpApprovalRequestResourceMcpToolCall.TypeValue, serverLabel: String, message: String, name: String?, arguments: JSON?) {
            self.type = type
            self.serverLabel = serverLabel
            self.message = message
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI.McpApprovalRequestResourceMcpToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpApprovalRequestResourceMcpToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolCall = "mcp_tool_call"
    }
}
