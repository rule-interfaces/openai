public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AssistantMessageItemResource.TypeValue
        public var id: String
        public var turnId: String
        public let role: OpenAI.AssistantMessageItemResource.Role
        public var status: OpenAI.AssistantMessageItemResource.Status
        public var content: [OpenAI.OutputTextResource]
        public var phase: OpenAI.AssistantMessageItemResource.Phase?

        public init(id: String, turnId: String, status: OpenAI.AssistantMessageItemResource.Status, content: [OpenAI.OutputTextResource], phase: OpenAI.AssistantMessageItemResource.Phase? = nil) {
            self.id = id
            self.turnId = turnId
            self.status = status
            self.content = content
            self.phase = phase
            self.type = .message
            self.role = .assistant
        }

        private init(
            type: OpenAI.AssistantMessageItemResource.TypeValue,
            id: String,
            turnId: String,
            role: OpenAI.AssistantMessageItemResource.Role,
            status: OpenAI.AssistantMessageItemResource.Status,
            content: [OpenAI.OutputTextResource],
            phase: OpenAI.AssistantMessageItemResource.Phase?
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.role = role
            self.status = status
            self.content = content
            self.phase = phase
        }
    }
}

extension OpenAI.AssistantMessageItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AssistantMessageItemResource.Role {
    public var description: String { rawValue }
}

extension OpenAI.AssistantMessageItemResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.AssistantMessageItemResource.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commentary": .commentary
            case "final_answer": .finalAnswer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commentary: "commentary"
        case .finalAnswer: "final_answer"
        case .other(let value): value
        }
    }
}

extension OpenAI.AssistantMessageItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.AssistantMessageItemResource {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.AssistantMessageItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.AssistantMessageItemResource {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}
