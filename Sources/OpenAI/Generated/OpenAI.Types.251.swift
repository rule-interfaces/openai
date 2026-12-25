public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var execution: OpenAI.ToolSearchOutput.Execution
        public var tools: [OpenAI.ReplayTool]
        public var status: OpenAI.ToolSearchOutput.Status
        public var callId: String?
        public var createdBy: String?

        public init(
            type: String,
            id: String,
            execution: OpenAI.ToolSearchOutput.Execution,
            tools: [OpenAI.ReplayTool],
            status: OpenAI.ToolSearchOutput.Status,
            callId: String? = nil,
            createdBy: String? = nil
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

extension OpenAI.ToolSearchOutput {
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

extension OpenAI.ToolSearchOutput {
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
    public struct AdditionalTools: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var role: OpenAI.AdditionalTools.Role
        public var tools: [OpenAI.ReplayTool]

        public init(type: String, id: String, role: OpenAI.AdditionalTools.Role, tools: [OpenAI.ReplayTool]) {
            self.type = type
            self.id = id
            self.role = role
            self.tools = tools
        }
    }
}

extension OpenAI.AdditionalTools {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case user
        case assistant
        case system
        case critic
        case discriminator
        case developer
        case tool
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "user": .user
                case "assistant": .assistant
                case "system": .system
                case "critic": .critic
                case "discriminator": .discriminator
                case "developer": .developer
                case "tool": .tool
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .user: "user"
            case .assistant: "assistant"
            case .system: "system"
            case .critic: "critic"
            case .discriminator: "discriminator"
            case .developer: "developer"
            case .tool: "tool"
            case .other(let value): value
            }
        }
    }
}
