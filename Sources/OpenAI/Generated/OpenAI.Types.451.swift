public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCallOutputItemResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var turnId: String
        public var type: String
        public var callId: String
        public var status: OpenAI.FunctionCallOutputItemResource.Status
        public var output: OpenAI.FunctionCallOutputResource?
        public var error: String?

        public init(
            id: String,
            turnId: String,
            type: String,
            callId: String,
            status: OpenAI.FunctionCallOutputItemResource.Status,
            output: OpenAI.FunctionCallOutputResource? = nil,
            error: String? = nil
        ) {
            self.id = id
            self.turnId = turnId
            self.type = type
            self.callId = callId
            self.status = status
            self.output = output
            self.error = error
        }
    }
}

extension OpenAI.FunctionCallOutputItemResource {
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
    public struct AgentMessageItemResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var turnId: String
        public var type: String
        public var senderAgentId: String
        public var recipientAgentId: String
        public var content: [OpenAI.AgentContentResource]

        public init(id: String, turnId: String, type: String, senderAgentId: String, recipientAgentId: String, content: [OpenAI.AgentContentResource]) {
            self.id = id
            self.turnId = turnId
            self.type = type
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
            self.content = content
        }
    }
}
