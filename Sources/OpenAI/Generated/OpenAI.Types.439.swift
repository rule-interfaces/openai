public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var threadId: String
        public var type: String
        public var content: [OpenAI.UserMessageItem.Content]
        public var attachments: [OpenAI.Attachment]
        public var inferenceOptions: OpenAI.InferenceOptions?

        public init(
            id: String,
            object: String,
            createdAt: Int64,
            threadId: String,
            type: String,
            content: [OpenAI.UserMessageItem.Content],
            attachments: [OpenAI.Attachment],
            inferenceOptions: OpenAI.InferenceOptions? = nil
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.content = content
            self.attachments = attachments
            self.inferenceOptions = inferenceOptions
        }
    }
}

extension OpenAI.UserMessageItem {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case userMessageInputText(OpenAI.UserMessageInputText)
        indirect case userMessageQuotedText(OpenAI.UserMessageQuotedText)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .userMessageInputText(try OpenAI.UserMessageInputText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("quoted_text") { return .userMessageQuotedText(try OpenAI.UserMessageQuotedText.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .userMessageInputText(let value): try OpenAI.UserMessageInputText.coder.json(value)
                    case .userMessageQuotedText(let value): try OpenAI.UserMessageQuotedText.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var threadId: String
        public var type: String
        public var content: [OpenAI.ResponseOutputText]

        public init(id: String, object: String, createdAt: Int64, threadId: String, type: String, content: [OpenAI.ResponseOutputText]) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.content = content
        }
    }
}
