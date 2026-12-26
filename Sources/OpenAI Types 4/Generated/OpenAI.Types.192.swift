public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSubagentCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateSubagentCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var status: OpenAI.CreateSubagentCallItemResource.Status
        public var agentId: String
        public var content: [OpenAI.AgentContentResource]
        public var model: String?
        public var reasoningEffort: String?

        public init(
            id: String,
            turnId: String,
            status: OpenAI.CreateSubagentCallItemResource.Status,
            agentId: String,
            content: [OpenAI.AgentContentResource],
            model: String? = nil,
            reasoningEffort: String? = nil
        ) {
            self.id = id
            self.turnId = turnId
            self.status = status
            self.agentId = agentId
            self.content = content
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.type = .createSubagentCall
        }

        private init(
            type: OpenAI.CreateSubagentCallItemResource.TypeValue,
            id: String,
            turnId: String,
            status: OpenAI.CreateSubagentCallItemResource.Status,
            agentId: String,
            content: [OpenAI.AgentContentResource],
            model: String?,
            reasoningEffort: String?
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

extension OpenAI.CreateSubagentCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateSubagentCallItemResource.Status {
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

extension OpenAI.CreateSubagentCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createSubagentCall = "create_subagent_call"
    }
}

extension OpenAI.CreateSubagentCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
