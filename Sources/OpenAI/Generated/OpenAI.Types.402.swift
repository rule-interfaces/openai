public import JSON
public import JSON_Macros

extension OpenAI {
    public enum ChatCompletionRequestAssistantMessageContentPart: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionRequestMessageContentPartText(OpenAI.ChatCompletionRequestMessageContentPartText)
        indirect case chatCompletionRequestMessageContentPartRefusal(OpenAI.ChatCompletionRequestMessageContentPartRefusal)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("text") {
                        return .chatCompletionRequestMessageContentPartText(try OpenAI.ChatCompletionRequestMessageContentPartText.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("refusal") {
                        return .chatCompletionRequestMessageContentPartRefusal(try OpenAI.ChatCompletionRequestMessageContentPartRefusal.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatCompletionRequestMessageContentPartText(let value): try OpenAI.ChatCompletionRequestMessageContentPartText.coder.json(value)
                    case .chatCompletionRequestMessageContentPartRefusal(let value): try OpenAI.ChatCompletionRequestMessageContentPartRefusal.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var function: OpenAI.ChatCompletionMessageToolCall.Function

        public init(id: String, type: String, function: OpenAI.ChatCompletionMessageToolCall.Function) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.ChatCompletionMessageToolCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var arguments: String

        public init(name: String, arguments: String) {
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageCustomToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var custom: OpenAI.ChatCompletionMessageCustomToolCall.Custom

        public init(id: String, type: String, custom: OpenAI.ChatCompletionMessageCustomToolCall.Custom) {
            self.id = id
            self.type = type
            self.custom = custom
        }
    }
}

extension OpenAI.ChatCompletionMessageCustomToolCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var input: String

        public init(name: String, input: String) {
            self.name = name
            self.input = input
        }
    }
}
