public import JSON
public import JSON_Macros

extension OpenAI {
    public enum BetaInputContent: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContent(OpenAI.BetaInputTextContent)
        indirect case betaInputImageContent(OpenAI.BetaInputImageContent)
        indirect case betaInputFileContent(OpenAI.BetaInputFileContent)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContent(try OpenAI.BetaInputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContent(try OpenAI.BetaInputImageContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContent(try OpenAI.BetaInputFileContent.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaInputTextContent(let value): try OpenAI.BetaInputTextContent.coder.json(value)
                    case .betaInputImageContent(let value): try OpenAI.BetaInputImageContent.coder.json(value)
                    case .betaInputFileContent(let value): try OpenAI.BetaInputFileContent.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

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

extension OpenAI.BetaInputMessage {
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

extension OpenAI.BetaInputMessage {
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
