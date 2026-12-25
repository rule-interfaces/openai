public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResumeSubagentCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var status: OpenAI.ResumeSubagentCallItemResource.Status
        public var senderAgentId: String
        public var recipientAgentId: String

        public init(type: String, id: String, turnId: String, status: OpenAI.ResumeSubagentCallItemResource.Status, senderAgentId: String, recipientAgentId: String) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentId = recipientAgentId
        }
    }
}

extension OpenAI.ResumeSubagentCallItemResource {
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
    public struct WaitForSubagentsCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var status: OpenAI.WaitForSubagentsCallItemResource.Status
        public var senderAgentId: String
        public var recipientAgentIds: [String]

        public init(type: String, id: String, turnId: String, status: OpenAI.WaitForSubagentsCallItemResource.Status, senderAgentId: String, recipientAgentIds: [String]) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentIds = recipientAgentIds
        }
    }
}

extension OpenAI.WaitForSubagentsCallItemResource {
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
