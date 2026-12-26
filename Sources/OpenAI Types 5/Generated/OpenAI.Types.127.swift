public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputMessageResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.InputMessageResource.TypeValue
        public var role: OpenAI.InputMessageResource.Role
        public var content: [OpenAI.ReturnedInputContent]
        public var status: OpenAI.InputMessageResource.Status?

        public init(id: String, role: OpenAI.InputMessageResource.Role, content: [OpenAI.ReturnedInputContent], status: OpenAI.InputMessageResource.Status? = nil) {
            self.id = id
            self.role = role
            self.content = content
            self.status = status
            self.type = .message
        }

        private init(
            id: String,
            type: OpenAI.InputMessageResource.TypeValue,
            role: OpenAI.InputMessageResource.Role,
            content: [OpenAI.ReturnedInputContent],
            status: OpenAI.InputMessageResource.Status?
        ) {
            self.id = id
            self.type = type
            self.role = role
            self.content = content
            self.status = status
        }
    }
}

extension OpenAI.InputMessageResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputMessageResource.Role {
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

extension OpenAI.InputMessageResource.Status {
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

extension OpenAI.InputMessageResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.InputMessageResource {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case developer
        case other(String)
    }
}

extension OpenAI.InputMessageResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
