public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderPython: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var source: String
        public var imageTag: String?

        public init(type: String, name: String, source: String, imageTag: String? = nil) {
            self.type = type
            self.name = name
            self.source = source
            self.imageTag = imageTag
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderScoreModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var model: String
        public var input: [OpenAI.EvalItem]
        public var samplingParams: OpenAI.GraderScoreModel.SamplingParams?
        public var range: [Double]?

        public init(type: String, name: String, model: String, input: [OpenAI.EvalItem], samplingParams: OpenAI.GraderScoreModel.SamplingParams? = nil, range: [Double]? = nil) {
            self.type = type
            self.name = name
            self.model = model
            self.input = input
            self.samplingParams = samplingParams
            self.range = range
        }
    }
}

extension OpenAI.GraderScoreModel.SamplingParams {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "minimal": .minimal
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                case "max": .max
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .minimal: "minimal"
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .max: "max"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.GraderScoreModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingParams: Hashable, Sendable, JSON.Coded {
        public var seed: Int64?
        public var topP: Double?
        public var temperature: Double?
        public var maxCompletionsTokens: Int64?
        public var reasoningEffort: OpenAI.GraderScoreModel.SamplingParams.ReasoningEffort?

        public init(
            seed: Int64? = nil,
            topP: Double? = nil,
            temperature: Double? = nil,
            maxCompletionsTokens: Int64? = nil,
            reasoningEffort: OpenAI.GraderScoreModel.SamplingParams.ReasoningEffort? = nil
        ) {
            self.seed = seed
            self.topP = topP
            self.temperature = temperature
            self.maxCompletionsTokens = maxCompletionsTokens
            self.reasoningEffort = reasoningEffort
        }
    }
}
