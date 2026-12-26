public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestDeveloperMessage: Hashable, Sendable, JSON.Coded {
        public var content: OpenAI.ChatCompletionRequestDeveloperMessage.Content
        public let role: OpenAI.ChatCompletionRequestDeveloperMessage.Role
        public var name: String?

        public init(content: OpenAI.ChatCompletionRequestDeveloperMessage.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .developer
        }

        private init(content: OpenAI.ChatCompletionRequestDeveloperMessage.Content, role: OpenAI.ChatCompletionRequestDeveloperMessage.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension OpenAI.ChatCompletionRequestDeveloperMessage.Content {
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

extension OpenAI.ChatCompletionRequestDeveloperMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestDeveloperMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionRequestDeveloperMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}
