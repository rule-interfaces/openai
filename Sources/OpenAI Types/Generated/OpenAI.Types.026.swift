public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderScoreModel: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.GraderScoreModel.TypeValue
        public var name: String
        public var model: String
        public var input: [OpenAI.EvalItem]
        public var samplingParams: OpenAI.GraderScoreModel.SamplingParams?
        public var range: [Double]?

        public init(name: String, model: String, input: [OpenAI.EvalItem], samplingParams: OpenAI.GraderScoreModel.SamplingParams? = nil, range: [Double]? = nil) {
            self.name = name
            self.model = model
            self.input = input
            self.samplingParams = samplingParams
            self.range = range
            self.type = .scoreModel
        }

        private init(type: OpenAI.GraderScoreModel.TypeValue, name: String, model: String, input: [OpenAI.EvalItem], samplingParams: OpenAI.GraderScoreModel.SamplingParams?, range: [Double]?) {
            self.type = type
            self.name = name
            self.model = model
            self.input = input
            self.samplingParams = samplingParams
            self.range = range
        }
    }
}

extension OpenAI.GraderScoreModel.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.GraderScoreModel.SamplingParams.ReasoningEffort {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.GraderScoreModel.SamplingParams {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension OpenAI.GraderScoreModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scoreModel = "score_model"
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
