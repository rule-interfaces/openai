public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestToolMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.ChatCompletionRequestToolMessage.Role
        public var content: OpenAI.ChatCompletionRequestToolMessage.Content
        public var toolCallId: String

        public init(content: OpenAI.ChatCompletionRequestToolMessage.Content, toolCallId: String) {
            self.content = content
            self.toolCallId = toolCallId
            self.role = .tool
        }

        private init(role: OpenAI.ChatCompletionRequestToolMessage.Role, content: OpenAI.ChatCompletionRequestToolMessage.Content, toolCallId: String) {
            self.role = role
            self.content = content
            self.toolCallId = toolCallId
        }
    }
}

extension OpenAI.ChatCompletionRequestToolMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestToolMessage.Content {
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

extension OpenAI.ChatCompletionRequestToolMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}

extension OpenAI.ChatCompletionRequestToolMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
    }
}
