public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolSearchOutputItemParam.TypeValue
        public var tools: [OpenAI.ToolSearchOutputTool]
        public var id: String?
        public var callId: String?
        public var execution: OpenAI.ToolSearchOutputItemParam.Execution?
        public var status: OpenAI.ToolSearchOutputItemParam.Status?

        public init(
            tools: [OpenAI.ToolSearchOutputTool],
            id: String? = nil,
            callId: String? = nil,
            execution: OpenAI.ToolSearchOutputItemParam.Execution? = nil,
            status: OpenAI.ToolSearchOutputItemParam.Status? = nil
        ) {
            self.tools = tools
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.type = .toolSearchOutput
        }

        private init(
            type: OpenAI.ToolSearchOutputItemParam.TypeValue,
            tools: [OpenAI.ToolSearchOutputTool],
            id: String?,
            callId: String?,
            execution: OpenAI.ToolSearchOutputItemParam.Execution?,
            status: OpenAI.ToolSearchOutputItemParam.Status?
        ) {
            self.type = type
            self.tools = tools
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
        }
    }
}

extension OpenAI.ToolSearchOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolSearchOutputItemParam.Execution {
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

extension OpenAI.ToolSearchOutputItemParam.Status {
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

extension OpenAI.ToolSearchOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchOutput = "tool_search_output"
    }
}

extension OpenAI.ToolSearchOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenAI.ToolSearchOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
