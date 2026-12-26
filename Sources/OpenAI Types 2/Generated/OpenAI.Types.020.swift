public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunGraderResponse: Hashable, Sendable, JSON.Coded {
        public var reward: Double
        public var metadata: OpenAI.RunGraderResponse.Metadata
        public var subRewards: JSON
        public var modelGraderTokenUsagePerModel: JSON

        public init(reward: Double, metadata: OpenAI.RunGraderResponse.Metadata, subRewards: JSON, modelGraderTokenUsagePerModel: JSON) {
            self.reward = reward
            self.metadata = metadata
            self.subRewards = subRewards
            self.modelGraderTokenUsagePerModel = modelGraderTokenUsagePerModel
        }
    }
}

extension OpenAI.RunGraderResponse.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var formulaParseError: Bool
        public var sampleParseError: Bool
        public var truncatedObservationError: Bool
        public var unresponsiveRewardError: Bool
        public var invalidVariableError: Bool
        public var otherError: Bool
        public var pythonGraderServerError: Bool
        public var pythonGraderRuntimeError: Bool
        public var modelGraderServerError: Bool
        public var modelGraderRefusalError: Bool
        public var modelGraderParseError: Bool
        public var pythonGraderServerErrorType: String?
        public var pythonGraderRuntimeErrorDetails: String?
        public var modelGraderServerErrorDetails: String?

        public init(
            formulaParseError: Bool,
            sampleParseError: Bool,
            truncatedObservationError: Bool,
            unresponsiveRewardError: Bool,
            invalidVariableError: Bool,
            otherError: Bool,
            pythonGraderServerError: Bool,
            pythonGraderRuntimeError: Bool,
            modelGraderServerError: Bool,
            modelGraderRefusalError: Bool,
            modelGraderParseError: Bool,
            pythonGraderServerErrorType: String? = nil,
            pythonGraderRuntimeErrorDetails: String? = nil,
            modelGraderServerErrorDetails: String? = nil
        ) {
            self.formulaParseError = formulaParseError
            self.sampleParseError = sampleParseError
            self.truncatedObservationError = truncatedObservationError
            self.unresponsiveRewardError = unresponsiveRewardError
            self.invalidVariableError = invalidVariableError
            self.otherError = otherError
            self.pythonGraderServerError = pythonGraderServerError
            self.pythonGraderRuntimeError = pythonGraderRuntimeError
            self.modelGraderServerError = modelGraderServerError
            self.modelGraderRefusalError = modelGraderRefusalError
            self.modelGraderParseError = modelGraderParseError
            self.pythonGraderServerErrorType = pythonGraderServerErrorType
            self.pythonGraderRuntimeErrorDetails = pythonGraderRuntimeErrorDetails
            self.modelGraderServerErrorDetails = modelGraderServerErrorDetails
        }
    }
}

extension OpenAI.RunGraderResponse.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUsage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var completionTokens: Int64?
        public var cachedTokens: Int64?

        public init(promptTokens: Int64, totalTokens: Int64, completionTokens: Int64? = nil, cachedTokens: Int64? = nil) {
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.completionTokens = completionTokens
            self.cachedTokens = cachedTokens
        }
    }
}

extension OpenAI.RunGraderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var errors: OpenAI.RunGraderResponse.Metadata.Errors
        public var executionTime: Double
        public var scores: JSON
        public var tokenUsage: OpenAI.RunGraderResponse.Metadata.TokenUsage?
        public var sampledModelName: String?

        public init(
            name: String,
            type: String,
            errors: OpenAI.RunGraderResponse.Metadata.Errors,
            executionTime: Double,
            scores: JSON,
            tokenUsage: OpenAI.RunGraderResponse.Metadata.TokenUsage? = nil,
            sampledModelName: String? = nil
        ) {
            self.name = name
            self.type = type
            self.errors = errors
            self.executionTime = executionTime
            self.scores = scores
            self.tokenUsage = tokenUsage
            self.sampledModelName = sampledModelName
        }
    }
}
