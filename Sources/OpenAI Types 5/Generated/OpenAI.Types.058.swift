public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestUserMessage: Hashable, Sendable, JSON.Coded {
        public var content: OpenAI.ChatCompletionRequestUserMessage.Content
        public let role: OpenAI.ChatCompletionRequestUserMessage.Role
        public var name: String?

        public init(content: OpenAI.ChatCompletionRequestUserMessage.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .user
        }

        private init(content: OpenAI.ChatCompletionRequestUserMessage.Content, role: OpenAI.ChatCompletionRequestUserMessage.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension OpenAI.ChatCompletionRequestUserMessage.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.ChatCompletionRequestUserMessageContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.ChatCompletionRequestUserMessageContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ChatCompletionRequestUserMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestUserMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestUserMessageContentPart])
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionRequestUserMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
