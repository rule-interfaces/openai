public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestToolMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.ChatCompletionRequestToolMessage.Content
        public var toolCallId: String

        public init(role: String, content: OpenAI.ChatCompletionRequestToolMessage.Content, toolCallId: String) {
            self.role = role
            self.content = content
            self.toolCallId = toolCallId
        }
    }
}

extension OpenAI.ChatCompletionRequestToolMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestFunctionMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var name: String
        public var content: String?

        public init(role: String, name: String, content: String? = nil) {
            self.role = role
            self.name = name
            self.content = content
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionAllowedToolsChoice: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allowedTools: OpenAI.ChatCompletionAllowedTools

        public init(type: String, allowedTools: OpenAI.ChatCompletionAllowedTools) {
            self.type = type
            self.allowedTools = allowedTools
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionNamedToolChoice: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var function: OpenAI.ChatCompletionNamedToolChoice.Function

        public init(type: String, function: OpenAI.ChatCompletionNamedToolChoice.Function) {
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.ChatCompletionNamedToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
