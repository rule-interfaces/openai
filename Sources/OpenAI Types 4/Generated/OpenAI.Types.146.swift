public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMCPToolCall.TypeValue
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
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.agent = agent
            self.output = output
            self.error = error
            self.status = status
            self.approvalRequestId = approvalRequestId
            self.type = .mcpCall
        }

        private init(
            type: OpenAI.BetaMCPToolCall.TypeValue,
            id: String,
            serverLabel: String,
            name: String,
            arguments: String,
            agent: OpenAI.BetaAgentTag?,
            output: String?,
            error: OpenAI.BetaMCPToolCallError?,
            status: OpenAI.BetaMCPToolCall.Status?,
            approvalRequestId: String?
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

extension OpenAI.BetaMCPToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMCPToolCall.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.BetaMCPToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpCall = "mcp_call"
    }
}

extension OpenAI.BetaMCPToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case calling
        case failed
        case other(String)
    }
}
