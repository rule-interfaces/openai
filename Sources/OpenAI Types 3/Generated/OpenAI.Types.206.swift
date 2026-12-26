public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPApprovalResponse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMCPApprovalResponse.TypeValue
        public var approvalRequestId: String
        public var approve: Bool
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var reason: String?

        public init(approvalRequestId: String, approve: Bool, agent: OpenAI.BetaAgentTag? = nil, id: String? = nil, reason: String? = nil) {
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.agent = agent
            self.id = id
            self.reason = reason
            self.type = .mcpApprovalResponse
        }

        private init(type: OpenAI.BetaMCPApprovalResponse.TypeValue, approvalRequestId: String, approve: Bool, agent: OpenAI.BetaAgentTag?, id: String?, reason: String?) {
            self.type = type
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.agent = agent
            self.id = id
            self.reason = reason
        }
    }
}

extension OpenAI.BetaMCPApprovalResponse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMCPApprovalResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalResponse = "mcp_approval_response"
    }
}
