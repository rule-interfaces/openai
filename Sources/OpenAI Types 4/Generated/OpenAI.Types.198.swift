public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceMcpApprovalRequest: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionRequiredActionResourceMcpApprovalRequest.TypeValue
        public var turnId: String
        public var requestId: String
        public var request: OpenAI.McpApprovalRequestResourceMcpToolCall

        public init(turnId: String, requestId: String, request: OpenAI.McpApprovalRequestResourceMcpToolCall) {
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
            self.type = .mcpApprovalRequest
        }

        private init(type: OpenAI.SessionRequiredActionResourceMcpApprovalRequest.TypeValue, turnId: String, requestId: String, request: OpenAI.McpApprovalRequestResourceMcpToolCall) {
            self.type = type
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
        }
    }
}

extension OpenAI.SessionRequiredActionResourceMcpApprovalRequest.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionRequiredActionResourceMcpApprovalRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalRequest = "mcp_approval_request"
    }
}
