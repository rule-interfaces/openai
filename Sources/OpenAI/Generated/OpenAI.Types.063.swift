public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFileResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderStringCheck: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var input: String
        public var reference: String
        public var operation: OpenAI.GraderStringCheck.Operation

        public init(type: String, name: String, input: String, reference: String, operation: OpenAI.GraderStringCheck.Operation) {
            self.type = type
            self.name = name
            self.input = input
            self.reference = reference
            self.operation = operation
        }
    }
}

extension OpenAI.GraderStringCheck {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case eq
        case ne
        case like
        case ilike
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "eq": .eq
                case "ne": .ne
                case "like": .like
                case "ilike": .ilike
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .eq: "eq"
            case .ne: "ne"
            case .like: "like"
            case .ilike: "ilike"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderTextSimilarity: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var input: String
        public var reference: String
        public var evaluationMetric: OpenAI.GraderTextSimilarity.EvaluationMetric

        public init(type: String, name: String, input: String, reference: String, evaluationMetric: OpenAI.GraderTextSimilarity.EvaluationMetric) {
            self.type = type
            self.name = name
            self.input = input
            self.reference = reference
            self.evaluationMetric = evaluationMetric
        }
    }
}

extension OpenAI.GraderTextSimilarity {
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
