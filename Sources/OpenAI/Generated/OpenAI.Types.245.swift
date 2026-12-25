public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var status: OpenAI.ApplyPatchToolCallOutputItemParam.Status
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var output: String?

        public init(type: String, callId: String, status: OpenAI.ApplyPatchToolCallOutputItemParam.Status, id: String? = nil, caller: OpenAI.ToolCallCallerParam? = nil, output: String? = nil) {
            self.type = type
            self.callId = callId
            self.status = status
            self.id = id
            self.caller = caller
            self.output = output
        }
    }
}

extension OpenAI.ApplyPatchToolCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case completed
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "completed": .completed
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .completed: "completed"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPListTools: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var serverLabel: String
        public var tools: [OpenAI.MCPListToolsTool]
        public var error: String?

        public init(type: String, id: String, serverLabel: String, tools: [OpenAI.MCPListToolsTool], error: String? = nil) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.error = error
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPApprovalRequest: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String

        public init(type: String, id: String, serverLabel: String, name: String, arguments: String) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPApprovalResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var approvalRequestId: String
        public var approve: Bool
        public var id: String?
        public var reason: String?

        public init(type: String, approvalRequestId: String, approve: Bool, id: String? = nil, reason: String? = nil) {
            self.type = type
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.id = id
            self.reason = reason
        }
    }
}
