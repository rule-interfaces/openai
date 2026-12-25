public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionNamedToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var custom: OpenAI.ChatCompletionNamedToolChoiceCustom.Custom

        public init(type: String, custom: OpenAI.ChatCompletionNamedToolChoiceCustom.Custom) {
            self.type = type
            self.custom = custom
        }
    }
}

extension OpenAI.ChatCompletionNamedToolChoiceCustom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponseMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String?
        public var refusal: String?
        public var toolCalls: [OpenAI.ChatCompletionResponseMessage.ToolCalls]?
        public var annotations: [OpenAI.ChatCompletionResponseMessage.Annotations]?
        public var functionCall: OpenAI.ChatCompletionResponseMessage.FunctionCall?
        public var audio: OpenAI.ChatCompletionResponseMessage.Audio?

        public init(
            role: String,
            content: String? = nil,
            refusal: String? = nil,
            toolCalls: [OpenAI.ChatCompletionResponseMessage.ToolCalls]? = nil,
            annotations: [OpenAI.ChatCompletionResponseMessage.Annotations]? = nil,
            functionCall: OpenAI.ChatCompletionResponseMessage.FunctionCall? = nil,
            audio: OpenAI.ChatCompletionResponseMessage.Audio? = nil
        ) {
            self.role = role
            self.content = content
            self.refusal = refusal
            self.toolCalls = toolCalls
            self.annotations = annotations
            self.functionCall = functionCall
            self.audio = audio
        }
    }
}

extension OpenAI.ChatCompletionResponseMessage.Annotations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlCitation: Hashable, Sendable, JSON.Coded {
        public var endIndex: Int64
        public var startIndex: Int64
        public var url: String
        public var title: String

        public init(endIndex: Int64, startIndex: Int64, url: String, title: String) {
            self.endIndex = endIndex
            self.startIndex = startIndex
            self.url = url
            self.title = title
        }
    }
}

extension OpenAI.ChatCompletionResponseMessage {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionMessageToolCall(OpenAI.ChatCompletionMessageToolCall)
        indirect case chatCompletionMessageCustomToolCall(OpenAI.ChatCompletionMessageCustomToolCall)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .chatCompletionMessageToolCall(try OpenAI.ChatCompletionMessageToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .chatCompletionMessageCustomToolCall(try OpenAI.ChatCompletionMessageCustomToolCall.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatCompletionMessageToolCall(let value): try OpenAI.ChatCompletionMessageToolCall.coder.json(value)
                    case .chatCompletionMessageCustomToolCall(let value): try OpenAI.ChatCompletionMessageCustomToolCall.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ChatCompletionResponseMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var urlCitation: OpenAI.ChatCompletionResponseMessage.Annotations.UrlCitation

        public init(type: String, urlCitation: OpenAI.ChatCompletionResponseMessage.Annotations.UrlCitation) {
            self.type = type
            self.urlCitation = urlCitation
        }
    }
}

extension OpenAI.ChatCompletionResponseMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var name: String

        public init(arguments: String, name: String) {
            self.arguments = arguments
            self.name = name
        }
    }
}

extension OpenAI.ChatCompletionResponseMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var expiresAt: Int64
        public var data: String
        public var transcript: String

        public init(id: String, expiresAt: Int64, data: String, transcript: String) {
            self.id = id
            self.expiresAt = expiresAt
            self.data = data
            self.transcript = transcript
        }
    }
}
