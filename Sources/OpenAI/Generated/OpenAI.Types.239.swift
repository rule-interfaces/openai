public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchCallItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var arguments: JSON
        public var id: String?
        public var callId: String?
        public var execution: OpenAI.ToolSearchCallItemParam.Execution?
        public var status: OpenAI.ToolSearchCallItemParam.Status?

        public init(
            type: String,
            arguments: JSON,
            id: String? = nil,
            callId: String? = nil,
            execution: OpenAI.ToolSearchCallItemParam.Execution? = nil,
            status: OpenAI.ToolSearchCallItemParam.Status? = nil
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

extension OpenAI.ToolSearchCallItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case server
        case client
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "server": .server
                case "client": .client
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .server: "server"
            case .client: "client"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ToolSearchCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var tools: [OpenAI.ToolSearchOutputTool]
        public var id: String?
        public var callId: String?
        public var execution: OpenAI.ToolSearchOutputItemParam.Execution?
        public var status: OpenAI.ToolSearchOutputItemParam.Status?

        public init(
            type: String,
            tools: [OpenAI.ToolSearchOutputTool],
            id: String? = nil,
            callId: String? = nil,
            execution: OpenAI.ToolSearchOutputItemParam.Execution? = nil,
            status: OpenAI.ToolSearchOutputItemParam.Status? = nil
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

extension OpenAI.ToolSearchOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case server
        case client
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "server": .server
                case "client": .client
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .server: "server"
            case .client: "client"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ToolSearchOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
