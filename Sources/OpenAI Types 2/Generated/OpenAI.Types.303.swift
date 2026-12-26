public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitForSubagentsCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WaitForSubagentsCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var status: OpenAI.WaitForSubagentsCallItemResource.Status
        public var senderAgentId: String
        public var recipientAgentIds: [String]

        public init(id: String, turnId: String, status: OpenAI.WaitForSubagentsCallItemResource.Status, senderAgentId: String, recipientAgentIds: [String]) {
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentIds = recipientAgentIds
            self.type = .waitForSubagentsCall
        }

        private init(
            type: OpenAI.WaitForSubagentsCallItemResource.TypeValue,
            id: String,
            turnId: String,
            status: OpenAI.WaitForSubagentsCallItemResource.Status,
            senderAgentId: String,
            recipientAgentIds: [String]
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.senderAgentId = senderAgentId
            self.recipientAgentIds = recipientAgentIds
        }
    }
}

extension OpenAI.WaitForSubagentsCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WaitForSubagentsCallItemResource.Status {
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

extension OpenAI.WaitForSubagentsCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitForSubagentsCall = "wait_for_subagents_call"
    }
}

extension OpenAI.WaitForSubagentsCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
