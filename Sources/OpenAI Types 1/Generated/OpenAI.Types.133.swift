public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionNamedToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionNamedToolChoiceCustom.TypeValue
        public var custom: OpenAI.ChatCompletionNamedToolChoiceCustom.Custom

        public init(custom: OpenAI.ChatCompletionNamedToolChoiceCustom.Custom) {
            self.custom = custom
            self.type = .custom
        }

        private init(type: OpenAI.ChatCompletionNamedToolChoiceCustom.TypeValue, custom: OpenAI.ChatCompletionNamedToolChoiceCustom.Custom) {
            self.type = type
            self.custom = custom
        }
    }
}

extension OpenAI.ChatCompletionNamedToolChoiceCustom.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionNamedToolChoiceCustom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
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
