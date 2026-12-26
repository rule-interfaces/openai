public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourceChoice: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AnswerResourceChoice.TypeValue
        public var choice: OpenAI.ChoiceValueResource
        public var probabilities: [OpenAI.ChoiceProbabilityResource]
        public var confidence: Double
        public var name: String?

        public init(choice: OpenAI.ChoiceValueResource, probabilities: [OpenAI.ChoiceProbabilityResource], confidence: Double, name: String? = nil) {
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
            self.name = name
            self.type = .choice
        }

        private init(type: OpenAI.AnswerResourceChoice.TypeValue, choice: OpenAI.ChoiceValueResource, probabilities: [OpenAI.ChoiceProbabilityResource], confidence: Double, name: String?) {
            self.type = type
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
            self.name = name
        }
    }
}

extension OpenAI.AnswerResourceChoice.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AnswerResourceChoice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}
