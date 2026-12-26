public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolSearchOutput.TypeValue
        public var id: String
        public var execution: OpenAI.ToolSearchOutput.Execution
        public var tools: [OpenAI.ReplayTool]
        public var status: OpenAI.ToolSearchOutput.Status
        public var callId: String?
        public var createdBy: String?

        public init(id: String, execution: OpenAI.ToolSearchOutput.Execution, tools: [OpenAI.ReplayTool], status: OpenAI.ToolSearchOutput.Status, callId: String? = nil, createdBy: String? = nil) {
            self.id = id
            self.execution = execution
            self.tools = tools
            self.status = status
            self.callId = callId
            self.createdBy = createdBy
            self.type = .toolSearchOutput
        }

        private init(
            type: OpenAI.ToolSearchOutput.TypeValue,
            id: String,
            execution: OpenAI.ToolSearchOutput.Execution,
            tools: [OpenAI.ReplayTool],
            status: OpenAI.ToolSearchOutput.Status,
            callId: String?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.execution = execution
            self.tools = tools
            self.status = status
            self.callId = callId
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.ToolSearchOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolSearchOutput.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server": .server
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .server: "server"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension OpenAI.ToolSearchOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.ToolSearchOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchOutput = "tool_search_output"
    }
}

extension OpenAI.ToolSearchOutput {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenAI.ToolSearchOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
