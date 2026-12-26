public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPApprovalRequest: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MCPApprovalRequest.TypeValue
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String

        public init(id: String, serverLabel: String, name: String, arguments: String) {
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.type = .mcpApprovalRequest
        }

        private init(type: OpenAI.MCPApprovalRequest.TypeValue, id: String, serverLabel: String, name: String, arguments: String) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI.MCPApprovalRequest.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MCPApprovalRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalRequest = "mcp_approval_request"
    }
}
