public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var serverLabel: String
        public var name: String
        public var arguments: JSON
        public var status: OpenAI.McpCallItemResource.Status
        public var output: JSON?
        public var error: JSON?

        public init(id: String, turnId: String, serverLabel: String, name: String, arguments: JSON, status: OpenAI.McpCallItemResource.Status, output: JSON? = nil, error: JSON? = nil) {
            self.id = id
            self.turnId = turnId
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.status = status
            self.output = output
            self.error = error
            self.type = .mcpCall
        }

        private init(
            type: OpenAI.McpCallItemResource.TypeValue,
            id: String,
            turnId: String,
            serverLabel: String,
            name: String,
            arguments: JSON,
            status: OpenAI.McpCallItemResource.Status,
            output: JSON?,
            error: JSON?
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.status = status
            self.output = output
            self.error = error
        }
    }
}

extension OpenAI.McpCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpCallItemResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.McpCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpCall = "mcp_call"
    }
}

extension OpenAI.McpCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
