public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputMcpApprovalRequestResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionInputParamAgentSessionInputMcpApprovalRequestResult.TypeValue
        public var requestId: String
        public var response: OpenAI.McpApprovalResponseParamMcpToolCall

        public init(requestId: String, response: OpenAI.McpApprovalResponseParamMcpToolCall) {
            self.requestId = requestId
            self.response = response
            self.type = .agentSessionInputMcpApprovalRequestResult
        }

        private init(type: OpenAI.SessionInputParamAgentSessionInputMcpApprovalRequestResult.TypeValue, requestId: String, response: OpenAI.McpApprovalResponseParamMcpToolCall) {
            self.type = type
            self.requestId = requestId
            self.response = response
        }
    }
}

extension OpenAI.SessionInputParamAgentSessionInputMcpApprovalRequestResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionInputParamAgentSessionInputMcpApprovalRequestResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionInputMcpApprovalRequestResult = "agent.session.input.mcp_approval_request_result"
    }
}
