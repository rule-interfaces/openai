public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.ChatCompletionMessageToolCall.TypeValue
        public var function: OpenAI.ChatCompletionMessageToolCall.Function

        public init(id: String, function: OpenAI.ChatCompletionMessageToolCall.Function) {
            self.id = id
            self.function = function
            self.type = .function
        }

        private init(id: String, type: OpenAI.ChatCompletionMessageToolCall.TypeValue, function: OpenAI.ChatCompletionMessageToolCall.Function) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.ChatCompletionMessageToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionMessageToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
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
