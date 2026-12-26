public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResumeSubagentCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResumeSubagentCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var status: OpenAI.ResumeSubagentCallItemResource.Status
        public var senderAgentId: String
        public var recipientAgentId: String

        public init(id: String, turnId: String, status: OpenAI.ResumeSubagentCallItemResource.Status, senderAgentId: String, recipientAgentId: String) {
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
            self.type = .resumeSubagentCall
        }

        private init(
            type: OpenAI.ResumeSubagentCallItemResource.TypeValue,
            id: String,
            turnId: String,
            status: OpenAI.ResumeSubagentCallItemResource.Status,
            senderAgentId: String,
            recipientAgentId: String
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
        }
    }
}

extension OpenAI.ResumeSubagentCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResumeSubagentCallItemResource.Status {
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

extension OpenAI.ResumeSubagentCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resumeSubagentCall = "resume_subagent_call"
    }
}

extension OpenAI.ResumeSubagentCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
