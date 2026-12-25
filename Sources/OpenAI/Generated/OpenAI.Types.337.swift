public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var execution: OpenAI.BetaToolSearchOutput.Execution
        public var tools: [OpenAI.BetaReplayTool]
        public var status: OpenAI.BetaToolSearchOutput.Status
        public var agent: OpenAI.BetaAgentTag?
        public var callId: String?
        public var createdBy: String?

        public init(
            type: String,
            id: String,
            execution: OpenAI.BetaToolSearchOutput.Execution,
            tools: [OpenAI.BetaReplayTool],
            status: OpenAI.BetaToolSearchOutput.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            callId: String? = nil,
            createdBy: String? = nil
        ) {
            self.type = type
            self.id = id
            self.execution = execution
            self.tools = tools
            self.status = status
            self.agent = agent
            self.callId = callId
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaToolSearchOutput {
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

extension OpenAI.BetaToolSearchOutput {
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
