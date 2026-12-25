public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.CreateChatCompletionResponse]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.CreateChatCompletionResponse], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    public enum ChatCompletionRequestMessage: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionRequestDeveloperMessage(OpenAI.ChatCompletionRequestDeveloperMessage)
        indirect case chatCompletionRequestSystemMessage(OpenAI.ChatCompletionRequestSystemMessage)
        indirect case chatCompletionRequestUserMessage(OpenAI.ChatCompletionRequestUserMessage)
        indirect case chatCompletionRequestAssistantMessage(OpenAI.ChatCompletionRequestAssistantMessage)
        indirect case chatCompletionRequestToolMessage(OpenAI.ChatCompletionRequestToolMessage)
        indirect case chatCompletionRequestFunctionMessage(OpenAI.ChatCompletionRequestFunctionMessage)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["role"] == .string("tool") { return .chatCompletionRequestToolMessage(try OpenAI.ChatCompletionRequestToolMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("developer") { return .chatCompletionRequestDeveloperMessage(try OpenAI.ChatCompletionRequestDeveloperMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("system") { return .chatCompletionRequestSystemMessage(try OpenAI.ChatCompletionRequestSystemMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("user") { return .chatCompletionRequestUserMessage(try OpenAI.ChatCompletionRequestUserMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("function") { return .chatCompletionRequestFunctionMessage(try OpenAI.ChatCompletionRequestFunctionMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("assistant") { return .chatCompletionRequestAssistantMessage(try OpenAI.ChatCompletionRequestAssistantMessage.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatCompletionRequestDeveloperMessage(let value): try OpenAI.ChatCompletionRequestDeveloperMessage.coder.json(value)
                    case .chatCompletionRequestSystemMessage(let value): try OpenAI.ChatCompletionRequestSystemMessage.coder.json(value)
                    case .chatCompletionRequestUserMessage(let value): try OpenAI.ChatCompletionRequestUserMessage.coder.json(value)
                    case .chatCompletionRequestAssistantMessage(let value): try OpenAI.ChatCompletionRequestAssistantMessage.coder.json(value)
                    case .chatCompletionRequestToolMessage(let value): try OpenAI.ChatCompletionRequestToolMessage.coder.json(value)
                    case .chatCompletionRequestFunctionMessage(let value): try OpenAI.ChatCompletionRequestFunctionMessage.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
