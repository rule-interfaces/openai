public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpApprovalResponseParamMcpToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpApprovalResponseParamMcpToolCall.TypeValue
        public var decision: OpenAI.McpApprovalResponseParamMcpToolCall.Decision

        public init(decision: OpenAI.McpApprovalResponseParamMcpToolCall.Decision) {
            self.decision = decision
            self.type = .mcpToolCall
        }

        private init(type: OpenAI.McpApprovalResponseParamMcpToolCall.TypeValue, decision: OpenAI.McpApprovalResponseParamMcpToolCall.Decision) {
            self.type = type
            self.decision = decision
        }
    }
}

extension OpenAI.McpApprovalResponseParamMcpToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpApprovalResponseParamMcpToolCall.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approve": .approve
            case "deny": .deny
            case "cancel": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "approve"
        case .deny: "deny"
        case .cancel: "cancel"
        case .other(let value): value
        }
    }
}

extension OpenAI.McpApprovalResponseParamMcpToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolCall = "mcp_tool_call"
    }
}

extension OpenAI.McpApprovalResponseParamMcpToolCall {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case deny
        case cancel
        case other(String)
    }
}
