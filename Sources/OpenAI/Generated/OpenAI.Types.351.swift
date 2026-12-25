public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPApprovalResponseResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var approvalRequestId: String
        public var approve: Bool
        public var agent: OpenAI.BetaAgentTag?
        public var reason: String?

        public init(type: String, id: String, approvalRequestId: String, approve: Bool, agent: OpenAI.BetaAgentTag? = nil, reason: String? = nil) {
            self.type = type
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.agent = agent
            self.reason = reason
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?
        public var output: String?
        public var error: OpenAI.BetaMCPToolCallError?
        public var status: OpenAI.BetaMCPToolCall.Status?
        public var approvalRequestId: String?

        public init(
            type: String,
            id: String,
            serverLabel: String,
            name: String,
            arguments: String,
            agent: OpenAI.BetaAgentTag? = nil,
            output: String? = nil,
            error: OpenAI.BetaMCPToolCallError? = nil,
            status: OpenAI.BetaMCPToolCall.Status? = nil,
            approvalRequestId: String? = nil
        ) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.agent = agent
            self.output = output
            self.error = error
            self.status = status
            self.approvalRequestId = approvalRequestId
        }
    }
}

extension OpenAI.BetaMCPToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case calling
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                case "calling": .calling
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .calling: "calling"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}
