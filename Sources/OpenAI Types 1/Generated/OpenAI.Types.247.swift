public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageCustomToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.ChatCompletionMessageCustomToolCall.TypeValue
        public var custom: OpenAI.ChatCompletionMessageCustomToolCall.Custom

        public init(id: String, custom: OpenAI.ChatCompletionMessageCustomToolCall.Custom) {
            self.id = id
            self.custom = custom
            self.type = .custom
        }

        private init(id: String, type: OpenAI.ChatCompletionMessageCustomToolCall.TypeValue, custom: OpenAI.ChatCompletionMessageCustomToolCall.Custom) {
            self.id = id
            self.type = type
            self.custom = custom
        }
    }
}

extension OpenAI.ChatCompletionMessageCustomToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionMessageCustomToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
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
