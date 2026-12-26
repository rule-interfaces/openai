public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourceScore: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AnswerResourceScore.TypeValue
        public var score: Double
        public var probabilities: [OpenAI.ScoreProbabilityResource]
        public var confidence: Double
        public var name: String?

        public init(score: Double, probabilities: [OpenAI.ScoreProbabilityResource], confidence: Double, name: String? = nil) {
            self.score = score
            self.probabilities = probabilities
            self.confidence = confidence
            self.name = name
            self.type = .score
        }

        private init(type: OpenAI.AnswerResourceScore.TypeValue, score: Double, probabilities: [OpenAI.ScoreProbabilityResource], confidence: Double, name: String?) {
            self.type = type
            self.score = score
            self.probabilities = probabilities
            self.confidence = confidence
            self.name = name
        }
    }
}

extension OpenAI.AnswerResourceScore.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AnswerResourceScore {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
