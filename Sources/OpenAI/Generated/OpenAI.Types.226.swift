public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestUserMessage: Hashable, Sendable, JSON.Coded {
        public var content: OpenAI.ChatCompletionRequestUserMessage.Content
        public var role: String
        public var name: String?

        public init(content: OpenAI.ChatCompletionRequestUserMessage.Content, role: String, name: String? = nil) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension OpenAI.ChatCompletionRequestUserMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestUserMessageContentPart])
        case other(JSON)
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
}
