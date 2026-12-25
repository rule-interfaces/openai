public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSubagentCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var status: OpenAI.CreateSubagentCallItemResource.Status
        public var agentId: String
        public var content: [OpenAI.AgentContentResource]
        public var model: String?
        public var reasoningEffort: String?

        public init(
            type: String,
            id: String,
            turnId: String,
            status: OpenAI.CreateSubagentCallItemResource.Status,
            agentId: String,
            content: [OpenAI.AgentContentResource],
            model: String? = nil,
            reasoningEffort: String? = nil
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.agentId = agentId
            self.content = content
            self.model = model
            self.reasoningEffort = reasoningEffort
        }
    }
}

extension OpenAI.CreateSubagentCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .failed: "failed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendSubagentInputCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var status: OpenAI.SendSubagentInputCallItemResource.Status
        public var senderAgentId: String
        public var recipientAgentId: String
        public var content: [OpenAI.AgentContentResource]

        public init(
            type: String,
            id: String,
            turnId: String,
            status: OpenAI.SendSubagentInputCallItemResource.Status,
            senderAgentId: String,
            recipientAgentId: String,
            content: [OpenAI.AgentContentResource]
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
            self.content = content
        }
    }
}

extension OpenAI.SendSubagentInputCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .failed: "failed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
