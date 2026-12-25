public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputMessageResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var role: OpenAI.InputMessageResource.Role
        public var content: [OpenAI.ReturnedInputContent]
        public var status: OpenAI.InputMessageResource.Status?

        public init(id: String, type: String, role: OpenAI.InputMessageResource.Role, content: [OpenAI.ReturnedInputContent], status: OpenAI.InputMessageResource.Status? = nil) {
            self.id = id
            self.type = type
            self.role = role
            self.content = content
            self.status = status
        }
    }
}

extension OpenAI.InputMessageResource {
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

extension OpenAI.InputMessageResource {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDeadline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var deadline: String
        public var reason: OpenAI.ReasoningDeadline.Reason

        public init(type: String, id: String, deadline: String, reason: OpenAI.ReasoningDeadline.Reason) {
            self.type = type
            self.id = id
            self.deadline = deadline
            self.reason = reason
        }
    }
}

extension OpenAI.ReasoningDeadline {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case activated
        case turnStart
        case updated
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "activated": .activated
                case "turn_start": .turnStart
                case "updated": .updated
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .activated: "activated"
            case .turnStart: "turn_start"
            case .updated: "updated"
            case .other(let value): value
            }
        }
    }
}
