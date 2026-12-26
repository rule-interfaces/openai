public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJobCheckpoint: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var fineTunedModelCheckpoint: String
        public var stepNumber: Int64
        public var metrics: OpenAI.FineTuningJobCheckpoint.Metrics
        public var fineTuningJobId: String
        public let object: OpenAI.FineTuningJobCheckpoint.Object

        public init(id: String, createdAt: Int64, fineTunedModelCheckpoint: String, stepNumber: Int64, metrics: OpenAI.FineTuningJobCheckpoint.Metrics, fineTuningJobId: String) {
            self.id = id
            self.createdAt = createdAt
            self.fineTunedModelCheckpoint = fineTunedModelCheckpoint
            self.stepNumber = stepNumber
            self.metrics = metrics
            self.fineTuningJobId = fineTuningJobId
            self.object = .fineTuningJobCheckpoint
        }

        private init(
            id: String,
            createdAt: Int64,
            fineTunedModelCheckpoint: String,
            stepNumber: Int64,
            metrics: OpenAI.FineTuningJobCheckpoint.Metrics,
            fineTuningJobId: String,
            object: OpenAI.FineTuningJobCheckpoint.Object
        ) {
            self.id = id
            self.createdAt = createdAt
            self.fineTunedModelCheckpoint = fineTunedModelCheckpoint
            self.stepNumber = stepNumber
            self.metrics = metrics
            self.fineTuningJobId = fineTuningJobId
            self.object = object
        }
    }
}

extension OpenAI.FineTuningJobCheckpoint.Object {
    public var description: String { rawValue }
}

extension OpenAI.FineTuningJobCheckpoint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var step: Double?
        public var trainLoss: Double?
        public var trainMeanTokenAccuracy: Double?
        public var validLoss: Double?
        public var validMeanTokenAccuracy: Double?
        public var fullValidLoss: Double?
        public var fullValidMeanTokenAccuracy: Double?

        public init(
            step: Double? = nil,
            trainLoss: Double? = nil,
            trainMeanTokenAccuracy: Double? = nil,
            validLoss: Double? = nil,
            validMeanTokenAccuracy: Double? = nil,
            fullValidLoss: Double? = nil,
            fullValidMeanTokenAccuracy: Double? = nil
        ) {
            self.step = step
            self.trainLoss = trainLoss
            self.trainMeanTokenAccuracy = trainMeanTokenAccuracy
            self.validLoss = validLoss
            self.validMeanTokenAccuracy = validMeanTokenAccuracy
            self.fullValidLoss = fullValidLoss
            self.fullValidMeanTokenAccuracy = fullValidMeanTokenAccuracy
        }
    }
}

extension OpenAI.FineTuningJobCheckpoint {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fineTuningJobCheckpoint = "fine_tuning.job.checkpoint"
    }
}
