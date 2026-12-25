public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateVaultCredentialAuthParamEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var secretValue: String

        public init(type: String, secretValue: String) {
            self.type = type
            self.secretValue = secretValue
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionStreamResponseDelta: Hashable, Sendable, JSON.Coded {
        public var audio: OpenAI.ChatCompletionStreamResponseDelta.Audio?
        public var content: String?
        public var functionCall: OpenAI.ChatCompletionStreamResponseDelta.FunctionCall?
        public var toolCalls: [OpenAI.ChatCompletionMessageToolCallChunk]?
        public var role: OpenAI.ChatCompletionStreamResponseDelta.Role?
        public var refusal: String?

        public init(
            audio: OpenAI.ChatCompletionStreamResponseDelta.Audio? = nil,
            content: String? = nil,
            functionCall: OpenAI.ChatCompletionStreamResponseDelta.FunctionCall? = nil,
            toolCalls: [OpenAI.ChatCompletionMessageToolCallChunk]? = nil,
            role: OpenAI.ChatCompletionStreamResponseDelta.Role? = nil,
            refusal: String? = nil
        ) {
            self.audio = audio
            self.content = content
            self.functionCall = functionCall
            self.toolCalls = toolCalls
            self.role = role
            self.refusal = refusal
        }
    }
}

extension OpenAI.ChatCompletionStreamResponseDelta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var expiresAt: Int64?
        public var data: String?
        public var transcript: String?

        public init(id: String? = nil, expiresAt: Int64? = nil, data: String? = nil, transcript: String? = nil) {
            self.id = id
            self.expiresAt = expiresAt
            self.data = data
            self.transcript = transcript
        }
    }
}

extension OpenAI.ChatCompletionStreamResponseDelta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String?
        public var name: String?

        public init(arguments: String? = nil, name: String? = nil) {
            self.arguments = arguments
            self.name = name
        }
    }
}

extension OpenAI.ChatCompletionStreamResponseDelta {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case developer
        case system
        case user
        case assistant
        case tool
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "developer": .developer
                case "system": .system
                case "user": .user
                case "assistant": .assistant
                case "tool": .tool
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .developer: "developer"
            case .system: "system"
            case .user: "user"
            case .assistant: "assistant"
            case .tool: "tool"
            case .other(let value): value
            }
        }
    }
}
