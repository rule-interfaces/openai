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
        public var object: String

        public init(id: String, createdAt: Int64, fineTunedModelCheckpoint: String, stepNumber: Int64, metrics: OpenAI.FineTuningJobCheckpoint.Metrics, fineTuningJobId: String, object: String) {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJobEvent: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var createdAt: Int64
        public var level: OpenAI.FineTuningJobEvent.Level
        public var message: String
        public var type: OpenAI.FineTuningJobEvent.TypeValue?
        public var data: JSON?

        public init(object: String, id: String, createdAt: Int64, level: OpenAI.FineTuningJobEvent.Level, message: String, type: OpenAI.FineTuningJobEvent.TypeValue? = nil, data: JSON? = nil) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.level = level
            self.message = message
            self.type = type
            self.data = data
        }
    }
}

extension OpenAI.FineTuningJobEvent {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case info
        case warn
        case error
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "info": .info
                case "warn": .warn
                case "error": .error
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .info: "info"
            case .warn: "warn"
            case .error: "error"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.FineTuningJobEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case message
        case metrics
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "message": .message
                case "metrics": .metrics
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .message: "message"
            case .metrics: "metrics"
            case .other(let value): value
            }
        }
    }
}
