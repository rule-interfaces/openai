public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolSearchCall.TypeValue
        public var id: String
        public var execution: OpenAI.ToolSearchCall.Execution
        public var arguments: JSON
        public var status: OpenAI.ToolSearchCall.Status
        public var callId: String?
        public var createdBy: String?

        public init(id: String, execution: OpenAI.ToolSearchCall.Execution, arguments: JSON, status: OpenAI.ToolSearchCall.Status, callId: String? = nil, createdBy: String? = nil) {
            self.id = id
            self.execution = execution
            self.arguments = arguments
            self.status = status
            self.callId = callId
            self.createdBy = createdBy
            self.type = .toolSearchCall
        }

        private init(
            type: OpenAI.ToolSearchCall.TypeValue,
            id: String,
            execution: OpenAI.ToolSearchCall.Execution,
            arguments: JSON,
            status: OpenAI.ToolSearchCall.Status,
            callId: String?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.execution = execution
            self.arguments = arguments
            self.status = status
            self.callId = callId
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.ToolSearchCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolSearchCall.Execution {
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

extension OpenAI.ToolSearchCall.Status {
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

extension OpenAI.ToolSearchCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}

extension OpenAI.ToolSearchCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenAI.ToolSearchCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
