public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendSubagentInputCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SendSubagentInputCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var status: OpenAI.SendSubagentInputCallItemResource.Status
        public var senderAgentId: String
        public var recipientAgentId: String
        public var content: [OpenAI.AgentContentResource]

        public init(id: String, turnId: String, status: OpenAI.SendSubagentInputCallItemResource.Status, senderAgentId: String, recipientAgentId: String, content: [OpenAI.AgentContentResource]) {
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
            self.content = content
            self.type = .sendSubagentInputCall
        }

        private init(
            type: OpenAI.SendSubagentInputCallItemResource.TypeValue,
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

extension OpenAI.SendSubagentInputCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SendSubagentInputCallItemResource.Status {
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

extension OpenAI.SendSubagentInputCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendSubagentInputCall = "send_subagent_input_call"
    }
}

extension OpenAI.SendSubagentInputCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
