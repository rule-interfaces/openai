public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MCPToolCall.TypeValue
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String
        public var output: String?
        public var error: OpenAI.MCPToolCallError?
        public var status: OpenAI.MCPToolCall.Status?
        public var approvalRequestId: String?

        public init(
            id: String,
            serverLabel: String,
            name: String,
            arguments: String,
            output: String? = nil,
            error: OpenAI.MCPToolCallError? = nil,
            status: OpenAI.MCPToolCall.Status? = nil,
            approvalRequestId: String? = nil
        ) {
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.output = output
            self.error = error
            self.status = status
            self.approvalRequestId = approvalRequestId
            self.type = .mcpCall
        }

        private init(
            type: OpenAI.MCPToolCall.TypeValue,
            id: String,
            serverLabel: String,
            name: String,
            arguments: String,
            output: String?,
            error: OpenAI.MCPToolCallError?,
            status: OpenAI.MCPToolCall.Status?,
            approvalRequestId: String?
        ) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.output = output
            self.error = error
            self.status = status
            self.approvalRequestId = approvalRequestId
        }
    }
}

extension OpenAI.MCPToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MCPToolCall.Status {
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

extension OpenAI.MCPToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpCall = "mcp_call"
    }
}

extension OpenAI.MCPToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case calling
        case failed
        case other(String)
    }
}
