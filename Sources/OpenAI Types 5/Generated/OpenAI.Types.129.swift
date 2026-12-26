public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputMessage: Hashable, Sendable, JSON.Coded {
        public var role: OpenAI.BetaInputMessage.Role
        public var content: [OpenAI.BetaInputContent]
        public var agent: OpenAI.BetaAgentTag?
        public var type: String?
        public var status: OpenAI.BetaInputMessage.Status?

        public init(role: OpenAI.BetaInputMessage.Role, content: [OpenAI.BetaInputContent], agent: OpenAI.BetaAgentTag? = nil, type: String? = nil, status: OpenAI.BetaInputMessage.Status? = nil) {
            self.role = role
            self.content = content
            self.agent = agent
            self.type = type
            self.status = status
        }
    }
}

extension OpenAI.BetaInputMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            case "developer": .developer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .developer: "developer"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaInputMessage.Status {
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

extension OpenAI.BetaInputMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case developer
        case other(String)
    }
}

extension OpenAI.BetaInputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
