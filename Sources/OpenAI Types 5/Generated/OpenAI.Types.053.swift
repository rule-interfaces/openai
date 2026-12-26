public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EasyInputMessage: Hashable, Sendable, JSON.Coded {
        public var role: OpenAI.EasyInputMessage.Role
        public var content: OpenAI.EasyInputMessage.Content
        public var phase: OpenAI.EasyInputMessage.Phase?
        public var type: String?

        public init(role: OpenAI.EasyInputMessage.Role, content: OpenAI.EasyInputMessage.Content, phase: OpenAI.EasyInputMessage.Phase? = nil, type: String? = nil) {
            self.role = role
            self.content = content
            self.phase = phase
            self.type = type
        }
    }
}

extension OpenAI.EasyInputMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            case "developer": .developer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .developer: "developer"
        case .other(let value): value
        }
    }
}

extension OpenAI.EasyInputMessage.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.InputContent.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.InputContent.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.EasyInputMessage.Phase {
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

extension OpenAI.EasyInputMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case developer
        case other(String)
    }
}

extension OpenAI.EasyInputMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputContent])
        case other(JSON)
    }
}

extension OpenAI.EasyInputMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}
