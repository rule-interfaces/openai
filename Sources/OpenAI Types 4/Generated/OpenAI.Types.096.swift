public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestSystemMessage: Hashable, Sendable, JSON.Coded {
        public var content: OpenAI.ChatCompletionRequestSystemMessage.Content
        public let role: OpenAI.ChatCompletionRequestSystemMessage.Role
        public var name: String?

        public init(content: OpenAI.ChatCompletionRequestSystemMessage.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .system
        }

        private init(content: OpenAI.ChatCompletionRequestSystemMessage.Content, role: OpenAI.ChatCompletionRequestSystemMessage.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension OpenAI.ChatCompletionRequestSystemMessage.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.ChatCompletionRequestMessageContentPartText.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.ChatCompletionRequestMessageContentPartText.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ChatCompletionRequestSystemMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestSystemMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionRequestSystemMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}
