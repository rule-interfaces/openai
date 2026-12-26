public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputMessage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.OutputMessage.TypeValue
        public let role: OpenAI.OutputMessage.Role
        public var content: [OpenAI.OutputMessageContent]
        public var status: OpenAI.OutputMessage.Status
        public var phase: OpenAI.OutputMessage.Phase?

        public init(id: String, content: [OpenAI.OutputMessageContent], status: OpenAI.OutputMessage.Status, phase: OpenAI.OutputMessage.Phase? = nil) {
            self.id = id
            self.content = content
            self.status = status
            self.phase = phase
            self.type = .message
            self.role = .assistant
        }

        private init(
            id: String,
            type: OpenAI.OutputMessage.TypeValue,
            role: OpenAI.OutputMessage.Role,
            content: [OpenAI.OutputMessageContent],
            status: OpenAI.OutputMessage.Status,
            phase: OpenAI.OutputMessage.Phase?
        ) {
            self.id = id
            self.type = type
            self.role = role
            self.content = content
            self.status = status
            self.phase = phase
        }
    }
}

extension OpenAI.OutputMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.OutputMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.OutputMessage.Phase {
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

extension OpenAI.OutputMessage.Status {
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

extension OpenAI.OutputMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.OutputMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.OutputMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}

extension OpenAI.OutputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
