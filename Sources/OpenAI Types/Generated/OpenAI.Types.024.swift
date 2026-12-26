public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderScoreModel: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalGraderScoreModel.TypeValue
        public var name: String
        public var model: String
        public var input: [OpenAI.EvalItem]
        public var samplingParams: OpenAI.EvalGraderScoreModel.SamplingParams?
        public var range: [Double]?
        public var passThreshold: Double?

        public init(name: String, model: String, input: [OpenAI.EvalItem], samplingParams: OpenAI.EvalGraderScoreModel.SamplingParams? = nil, range: [Double]? = nil, passThreshold: Double? = nil) {
            self.name = name
            self.model = model
            self.input = input
            self.samplingParams = samplingParams
            self.range = range
            self.passThreshold = passThreshold
            self.type = .scoreModel
        }

        private init(
            type: OpenAI.EvalGraderScoreModel.TypeValue,
            name: String,
            model: String,
            input: [OpenAI.EvalItem],
            samplingParams: OpenAI.EvalGraderScoreModel.SamplingParams?,
            range: [Double]?,
            passThreshold: Double?
        ) {
            self.type = type
            self.name = name
            self.model = model
            self.input = input
            self.samplingParams = samplingParams
            self.range = range
            self.passThreshold = passThreshold
        }
    }
}

extension OpenAI.EvalGraderScoreModel.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalGraderScoreModel.SamplingParams.ReasoningEffort {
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

extension OpenAI.EvalGraderScoreModel.SamplingParams {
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

extension OpenAI.EvalGraderScoreModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scoreModel = "score_model"
    }
}

extension OpenAI.EvalGraderScoreModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingParams: Hashable, Sendable, JSON.Coded {
        public var seed: Int64?
        public var topP: Double?
        public var temperature: Double?
        public var maxCompletionsTokens: Int64?
        public var reasoningEffort: OpenAI.EvalGraderScoreModel.SamplingParams.ReasoningEffort?

        public init(
            seed: Int64? = nil,
            topP: Double? = nil,
            temperature: Double? = nil,
            maxCompletionsTokens: Int64? = nil,
            reasoningEffort: OpenAI.EvalGraderScoreModel.SamplingParams.ReasoningEffort? = nil
        ) {
            self.seed = seed
            self.topP = topP
            self.temperature = temperature
            self.maxCompletionsTokens = maxCompletionsTokens
            self.reasoningEffort = reasoningEffort
        }
    }
}
