public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestAssistantMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.ChatCompletionRequestAssistantMessage.Role
        public var content: OpenAI.ChatCompletionRequestAssistantMessage.Content?
        public var refusal: String?
        public var name: String?
        public var audio: OpenAI.ChatCompletionRequestAssistantMessage.Audio?
        public var toolCalls: [OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls]?
        public var functionCall: OpenAI.ChatCompletionRequestAssistantMessage.FunctionCall?

        public init(
            content: OpenAI.ChatCompletionRequestAssistantMessage.Content? = nil,
            refusal: String? = nil,
            name: String? = nil,
            audio: OpenAI.ChatCompletionRequestAssistantMessage.Audio? = nil,
            toolCalls: [OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls]? = nil,
            functionCall: OpenAI.ChatCompletionRequestAssistantMessage.FunctionCall? = nil
        ) {
            self.content = content
            self.refusal = refusal
            self.name = name
            self.audio = audio
            self.toolCalls = toolCalls
            self.functionCall = functionCall
            self.role = .assistant
        }

        private init(
            role: OpenAI.ChatCompletionRequestAssistantMessage.Role,
            content: OpenAI.ChatCompletionRequestAssistantMessage.Content?,
            refusal: String?,
            name: String?,
            audio: OpenAI.ChatCompletionRequestAssistantMessage.Audio?,
            toolCalls: [OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls]?,
            functionCall: OpenAI.ChatCompletionRequestAssistantMessage.FunctionCall?
        ) {
            self.role = role
            self.content = content
            self.refusal = refusal
            self.name = name
            self.audio = audio
            self.toolCalls = toolCalls
            self.functionCall = functionCall
        }
    }
}

extension OpenAI.ChatCompletionRequestAssistantMessage.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.ChatCompletionRequestAssistantMessageContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.ChatCompletionRequestAssistantMessageContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ChatCompletionRequestAssistantMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls {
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

extension OpenAI.ChatCompletionRequestAssistantMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestAssistantMessageContentPart])
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionRequestAssistantMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.ChatCompletionRequestAssistantMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI.ChatCompletionRequestAssistantMessage {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionMessageToolCall(OpenAI.ChatCompletionMessageToolCall)
        indirect case chatCompletionMessageCustomToolCall(OpenAI.ChatCompletionMessageCustomToolCall)
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionRequestAssistantMessage {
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
