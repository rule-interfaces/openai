public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionModerationError: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionModerationError.TypeValue
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
            self.type = .error
        }

        private init(type: OpenAI.ChatCompletionModerationError.TypeValue, code: String, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.ChatCompletionModerationError.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionModerationError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
