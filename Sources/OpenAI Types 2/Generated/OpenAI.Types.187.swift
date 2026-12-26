public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPApprovalResponseResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MCPApprovalResponseResource.TypeValue
        public var id: String
        public var approvalRequestId: String
        public var approve: Bool
        public var reason: String?

        public init(id: String, approvalRequestId: String, approve: Bool, reason: String? = nil) {
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.reason = reason
            self.type = .mcpApprovalResponse
        }

        private init(type: OpenAI.MCPApprovalResponseResource.TypeValue, id: String, approvalRequestId: String, approve: Bool, reason: String?) {
            self.type = type
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.reason = reason
        }
    }
}

extension OpenAI.MCPApprovalResponseResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MCPApprovalResponseResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalResponse = "mcp_approval_response"
    }
}
