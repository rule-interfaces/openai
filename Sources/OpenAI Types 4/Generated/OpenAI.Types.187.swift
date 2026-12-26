public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageItemResource.TypeValue
        public var turnId: String
        public var role: OpenAI.MessageItemResource.Role
        public var content: [OpenAI.MessageContentResource]
        public var status: OpenAI.MessageItemResource.Status
        public var id: String?
        public var phase: OpenAI.MessageItemResource.Phase?

        public init(
            turnId: String,
            role: OpenAI.MessageItemResource.Role,
            content: [OpenAI.MessageContentResource],
            status: OpenAI.MessageItemResource.Status,
            id: String? = nil,
            phase: OpenAI.MessageItemResource.Phase? = nil
        ) {
            self.turnId = turnId
            self.role = role
            self.content = content
            self.status = status
            self.id = id
            self.phase = phase
            self.type = .message
        }

        private init(
            type: OpenAI.MessageItemResource.TypeValue,
            turnId: String,
            role: OpenAI.MessageItemResource.Role,
            content: [OpenAI.MessageContentResource],
            status: OpenAI.MessageItemResource.Status,
            id: String?,
            phase: OpenAI.MessageItemResource.Phase?
        ) {
            self.type = type
            self.turnId = turnId
            self.role = role
            self.content = content
            self.status = status
            self.id = id
            self.phase = phase
        }
    }
}

extension OpenAI.MessageItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageItemResource.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension OpenAI.MessageItemResource.Status {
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

extension OpenAI.MessageItemResource.Phase {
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

extension OpenAI.MessageItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.MessageItemResource {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension OpenAI.MessageItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.MessageItemResource {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}
