public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchCallItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolSearchCallItemParam.TypeValue
        public var arguments: JSON
        public var id: String?
        public var callId: String?
        public var execution: OpenAI.ToolSearchCallItemParam.Execution?
        public var status: OpenAI.ToolSearchCallItemParam.Status?

        public init(arguments: JSON, id: String? = nil, callId: String? = nil, execution: OpenAI.ToolSearchCallItemParam.Execution? = nil, status: OpenAI.ToolSearchCallItemParam.Status? = nil) {
            self.arguments = arguments
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.type = .toolSearchCall
        }

        private init(
            type: OpenAI.ToolSearchCallItemParam.TypeValue,
            arguments: JSON,
            id: String?,
            callId: String?,
            execution: OpenAI.ToolSearchCallItemParam.Execution?,
            status: OpenAI.ToolSearchCallItemParam.Status?
        ) {
            self.type = type
            self.arguments = arguments
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
        }
    }
}

extension OpenAI.ToolSearchCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolSearchCallItemParam.Execution {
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

extension OpenAI.ToolSearchCallItemParam.Status {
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

extension OpenAI.ToolSearchCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}

extension OpenAI.ToolSearchCallItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenAI.ToolSearchCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
