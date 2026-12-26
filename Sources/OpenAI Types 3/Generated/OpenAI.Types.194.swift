public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPApprovalResponseResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMCPApprovalResponseResource.TypeValue
        public var id: String
        public var approvalRequestId: String
        public var approve: Bool
        public var agent: OpenAI.BetaAgentTag?
        public var reason: String?

        public init(id: String, approvalRequestId: String, approve: Bool, agent: OpenAI.BetaAgentTag? = nil, reason: String? = nil) {
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.agent = agent
            self.reason = reason
            self.type = .mcpApprovalResponse
        }

        private init(type: OpenAI.BetaMCPApprovalResponseResource.TypeValue, id: String, approvalRequestId: String, approve: Bool, agent: OpenAI.BetaAgentTag?, reason: String?) {
            self.type = type
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.agent = agent
            self.reason = reason
        }
    }
}

extension OpenAI.BetaMCPApprovalResponseResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMCPApprovalResponseResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalResponse = "mcp_approval_response"
    }
}
