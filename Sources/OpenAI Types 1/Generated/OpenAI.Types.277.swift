public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourcePredicate: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AnswerResourcePredicate.TypeValue
        public var probability: Double
        public var name: String?

        public init(probability: Double, name: String? = nil) {
            self.probability = probability
            self.name = name
            self.type = .predicate
        }

        private init(type: OpenAI.AnswerResourcePredicate.TypeValue, probability: Double, name: String?) {
            self.type = type
            self.probability = probability
            self.name = name
        }
    }
}

extension OpenAI.AnswerResourcePredicate.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AnswerResourcePredicate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predicate
    }
}
