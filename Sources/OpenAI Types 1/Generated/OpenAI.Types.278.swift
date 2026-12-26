public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourceRefusal: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AnswerResourceRefusal.TypeValue
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
            self.type = .refusal
        }

        private init(type: OpenAI.AnswerResourceRefusal.TypeValue, name: String?) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.AnswerResourceRefusal.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AnswerResourceRefusal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
