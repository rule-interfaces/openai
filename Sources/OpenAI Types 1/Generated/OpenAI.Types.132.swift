public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionNamedToolChoice: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionNamedToolChoice.TypeValue
        public var function: OpenAI.ChatCompletionNamedToolChoice.Function

        public init(function: OpenAI.ChatCompletionNamedToolChoice.Function) {
            self.function = function
            self.type = .function
        }

        private init(type: OpenAI.ChatCompletionNamedToolChoice.TypeValue, function: OpenAI.ChatCompletionNamedToolChoice.Function) {
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.ChatCompletionNamedToolChoice.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionNamedToolChoice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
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
