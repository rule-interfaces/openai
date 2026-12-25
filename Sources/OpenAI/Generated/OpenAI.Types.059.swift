public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderTextSimilarity: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var input: String
        public var reference: String
        public var evaluationMetric: OpenAI.EvalGraderTextSimilarity.EvaluationMetric
        public var passThreshold: Double

        public init(type: String, name: String, input: String, reference: String, evaluationMetric: OpenAI.EvalGraderTextSimilarity.EvaluationMetric, passThreshold: Double) {
            self.type = type
            self.name = name
            self.input = input
            self.reference = reference
            self.evaluationMetric = evaluationMetric
            self.passThreshold = passThreshold
        }
    }
}

extension OpenAI.EvalGraderTextSimilarity {
    public enum EvaluationMetric: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
        public var rawValue: String {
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderPython: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var source: String
        public var imageTag: String?
        public var passThreshold: Double?

        public init(type: String, name: String, source: String, imageTag: String? = nil, passThreshold: Double? = nil) {
            self.type = type
            self.name = name
            self.source = source
            self.imageTag = imageTag
            self.passThreshold = passThreshold
        }
    }
}
