public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedSkillResourceSkillReference: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var skillId: String
        public var version: String
        public var name: String
        public var description: String

        public init(type: String, skillId: String, version: String, name: String, description: String) {
            self.type = type
            self.skillId = skillId
            self.version = version
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedSkillResourceInline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String

        public init(type: String, name: String, description: String) {
            self.type = type
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var turnId: String
        public var role: OpenAI.MessageItemResource.Role
        public var content: [OpenAI.MessageContentResource]
        public var status: OpenAI.MessageItemResource.Status
        public var id: String?
        public var phase: OpenAI.MessageItemResource.Phase?

        public init(
            type: String,
            turnId: String,
            role: OpenAI.MessageItemResource.Role,
            content: [OpenAI.MessageContentResource],
            status: OpenAI.MessageItemResource.Status,
            id: String? = nil,
            phase: OpenAI.MessageItemResource.Phase? = nil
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

extension OpenAI.MessageItemResource {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case assistant
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "assistant": .assistant
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .assistant: "assistant"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.MessageItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.MessageItemResource {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case commentary
        case finalAnswer
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "commentary": .commentary
                case "final_answer": .finalAnswer
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .commentary: "commentary"
            case .finalAnswer: "final_answer"
            case .other(let value): value
            }
        }
    }
}
