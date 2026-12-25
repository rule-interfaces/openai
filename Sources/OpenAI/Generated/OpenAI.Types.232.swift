public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkPolicyDomainSecretParam: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var name: String
        public var value: String

        public init(domain: String, name: String, value: String) {
            self.domain = domain
            self.name = name
            self.value = value
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputMessage: Hashable, Sendable, JSON.Coded {
        public var role: OpenAI.InputMessage.Role
        public var content: [OpenAI.InputContent]
        public var type: String?
        public var status: OpenAI.InputMessage.Status?

        public init(role: OpenAI.InputMessage.Role, content: [OpenAI.InputContent], type: String? = nil, status: OpenAI.InputMessage.Status? = nil) {
            self.role = role
            self.content = content
            self.type = type
            self.status = status
        }
    }
}

extension OpenAI.InputMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case system
        case developer
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "system": .system
                case "developer": .developer
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .system: "system"
            case .developer: "developer"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.InputMessage {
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
