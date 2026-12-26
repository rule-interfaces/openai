public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPApprovalRequest: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMCPApprovalRequest.TypeValue
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, serverLabel: String, name: String, arguments: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.agent = agent
            self.type = .mcpApprovalRequest
        }

        private init(type: OpenAI.BetaMCPApprovalRequest.TypeValue, id: String, serverLabel: String, name: String, arguments: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.agent = agent
        }
    }
}

extension OpenAI.BetaMCPApprovalRequest.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMCPApprovalRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalRequest = "mcp_approval_request"
    }
}
