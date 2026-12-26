public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderTextSimilarity: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.GraderTextSimilarity.TypeValue
        public var name: String
        public var input: String
        public var reference: String
        public var evaluationMetric: OpenAI.GraderTextSimilarity.EvaluationMetric

        public init(name: String, input: String, reference: String, evaluationMetric: OpenAI.GraderTextSimilarity.EvaluationMetric) {
            self.name = name
            self.input = input
            self.reference = reference
            self.evaluationMetric = evaluationMetric
            self.type = .textSimilarity
        }

        private init(type: OpenAI.GraderTextSimilarity.TypeValue, name: String, input: String, reference: String, evaluationMetric: OpenAI.GraderTextSimilarity.EvaluationMetric) {
            self.type = type
            self.name = name
            self.input = input
            self.reference = reference
            self.evaluationMetric = evaluationMetric
        }
    }
}

extension OpenAI.GraderTextSimilarity.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.GraderTextSimilarity.EvaluationMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cosine": .cosine
            case "fuzzy_match": .fuzzyMatch
            case "bleu": .bleu
            case "gleu": .gleu
            case "meteor": .meteor
            case "rouge_1": .rouge1
            case "rouge_2": .rouge2
            case "rouge_3": .rouge3
            case "rouge_4": .rouge4
            case "rouge_5": .rouge5
            case "rouge_l": .rougeL
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "cosine"
        case .fuzzyMatch: "fuzzy_match"
        case .bleu: "bleu"
        case .gleu: "gleu"
        case .meteor: "meteor"
        case .rouge1: "rouge_1"
        case .rouge2: "rouge_2"
        case .rouge3: "rouge_3"
        case .rouge4: "rouge_4"
        case .rouge5: "rouge_5"
        case .rougeL: "rouge_l"
        case .other(let value): value
        }
    }
}

extension OpenAI.GraderTextSimilarity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textSimilarity = "text_similarity"
    }
}

extension OpenAI.GraderTextSimilarity {
    public enum EvaluationMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case fuzzyMatch
        case bleu
        case gleu
        case meteor
        case rouge1
        case rouge2
        case rouge3
        case rouge4
        case rouge5
        case rougeL
        case other(String)
    }
}
