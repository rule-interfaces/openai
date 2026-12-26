public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartRefusal: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionRequestMessageContentPartRefusal.TypeValue
        public var refusal: String

        public init(refusal: String) {
            self.refusal = refusal
            self.type = .refusal
        }

        private init(type: OpenAI.ChatCompletionRequestMessageContentPartRefusal.TypeValue, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartRefusal.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestMessageContentPartRefusal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
