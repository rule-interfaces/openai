public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponseMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.ChatCompletionResponseMessage.Role
        public var content: String?
        public var refusal: String?
        public var toolCalls: [OpenAI.ChatCompletionResponseMessage.ToolCalls]?
        public var annotations: [OpenAI.ChatCompletionResponseMessage.Annotations]?
        public var functionCall: OpenAI.ChatCompletionResponseMessage.FunctionCall?
        public var audio: OpenAI.ChatCompletionResponseMessage.Audio?

        public init(
            content: String? = nil,
            refusal: String? = nil,
            toolCalls: [OpenAI.ChatCompletionResponseMessage.ToolCalls]? = nil,
            annotations: [OpenAI.ChatCompletionResponseMessage.Annotations]? = nil,
            functionCall: OpenAI.ChatCompletionResponseMessage.FunctionCall? = nil,
            audio: OpenAI.ChatCompletionResponseMessage.Audio? = nil
        ) {
            self.content = content
            self.refusal = refusal
            self.toolCalls = toolCalls
            self.annotations = annotations
            self.functionCall = functionCall
            self.audio = audio
            self.role = .assistant
        }

        private init(
            role: OpenAI.ChatCompletionResponseMessage.Role,
            content: String?,
            refusal: String?,
            toolCalls: [OpenAI.ChatCompletionResponseMessage.ToolCalls]?,
            annotations: [OpenAI.ChatCompletionResponseMessage.Annotations]?,
            functionCall: OpenAI.ChatCompletionResponseMessage.FunctionCall?,
            audio: OpenAI.ChatCompletionResponseMessage.Audio?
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

extension OpenAI.ChatCompletionResponseMessage.ToolCalls {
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

extension OpenAI.ChatCompletionResponseMessage.Annotations.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionResponseMessage.Annotations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlCitation = "url_citation"
    }
}

extension OpenAI.ChatCompletionResponseMessage.Annotations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlCitation: Hashable, Sendable, JSON.Coded {
        public var endIndex: Int64
        public var startIndex: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String

        public init(endIndex: Int64, startIndex: Int64, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, title: String) {
            self.endIndex = endIndex
            self.startIndex = startIndex
            self.url = url
            self.title = title
        }
    }
}

extension OpenAI.ChatCompletionResponseMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionResponseMessage {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionMessageToolCall(OpenAI.ChatCompletionMessageToolCall)
        indirect case chatCompletionMessageCustomToolCall(OpenAI.ChatCompletionMessageCustomToolCall)
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionResponseMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionResponseMessage.Annotations.TypeValue
        public var urlCitation: OpenAI.ChatCompletionResponseMessage.Annotations.UrlCitation

        public init(urlCitation: OpenAI.ChatCompletionResponseMessage.Annotations.UrlCitation) {
            self.urlCitation = urlCitation
            self.type = .urlCitation
        }

        private init(type: OpenAI.ChatCompletionResponseMessage.Annotations.TypeValue, urlCitation: OpenAI.ChatCompletionResponseMessage.Annotations.UrlCitation) {
            self.type = type
            self.urlCitation = urlCitation
        }
    }
}

extension OpenAI.ChatCompletionResponseMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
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
