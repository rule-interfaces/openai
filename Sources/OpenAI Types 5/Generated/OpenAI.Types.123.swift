public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputMessageResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.BetaInputMessageResource.TypeValue
        public var role: OpenAI.BetaInputMessageResource.Role
        public var content: [OpenAI.BetaReturnedInputContent]
        public var agent: OpenAI.BetaAgentTag?
        public var status: OpenAI.BetaInputMessageResource.Status?

        public init(
            id: String,
            role: OpenAI.BetaInputMessageResource.Role,
            content: [OpenAI.BetaReturnedInputContent],
            agent: OpenAI.BetaAgentTag? = nil,
            status: OpenAI.BetaInputMessageResource.Status? = nil
        ) {
            self.id = id
            self.role = role
            self.content = content
            self.agent = agent
            self.status = status
            self.type = .message
        }

        private init(
            id: String,
            type: OpenAI.BetaInputMessageResource.TypeValue,
            role: OpenAI.BetaInputMessageResource.Role,
            content: [OpenAI.BetaReturnedInputContent],
            agent: OpenAI.BetaAgentTag?,
            status: OpenAI.BetaInputMessageResource.Status?
        ) {
            self.id = id
            self.type = type
            self.role = role
            self.content = content
            self.agent = agent
            self.status = status
        }
    }
}

extension OpenAI.BetaInputMessageResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputMessageResource.Role {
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

extension OpenAI.BetaInputMessageResource.Status {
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

extension OpenAI.BetaInputMessageResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.BetaInputMessageResource {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case developer
        case other(String)
    }
}

extension OpenAI.BetaInputMessageResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
