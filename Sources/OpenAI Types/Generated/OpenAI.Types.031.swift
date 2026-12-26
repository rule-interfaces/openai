public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJob: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var model: String
        public let object: OpenAI.FineTuningJob.Object
        public var organizationId: String
        public var resultFiles: [String]
        public var status: OpenAI.FineTuningJob.Status
        public var trainingFile: String
        public var error: OpenAI.FineTuningJob.ErrorValue?
        public var fineTunedModel: String?
        public var finishedAt: Int64?
        public var hyperparameters: OpenAI.FineTuningJob.Hyperparameters?
        public var trainedTokens: Int64?
        public var validationFile: String?
        public var integrations: [OpenAI.FineTuningIntegration]?
        public var seed: Int64?
        public var estimatedFinish: Int64?
        public var method: OpenAI.FineTuneMethod?
        public var metadata: [String: String]?

        public init(
            id: String,
            createdAt: Int64,
            model: String,
            organizationId: String,
            resultFiles: [String],
            status: OpenAI.FineTuningJob.Status,
            trainingFile: String,
            error: OpenAI.FineTuningJob.ErrorValue? = nil,
            fineTunedModel: String? = nil,
            finishedAt: Int64? = nil,
            hyperparameters: OpenAI.FineTuningJob.Hyperparameters? = nil,
            trainedTokens: Int64? = nil,
            validationFile: String? = nil,
            integrations: [OpenAI.FineTuningIntegration]? = nil,
            seed: Int64? = nil,
            estimatedFinish: Int64? = nil,
            method: OpenAI.FineTuneMethod? = nil,
            metadata: [String: String]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.model = model
            self.organizationId = organizationId
            self.resultFiles = resultFiles
            self.status = status
            self.trainingFile = trainingFile
            self.error = error
            self.fineTunedModel = fineTunedModel
            self.finishedAt = finishedAt
            self.hyperparameters = hyperparameters
            self.trainedTokens = trainedTokens
            self.validationFile = validationFile
            self.integrations = integrations
            self.seed = seed
            self.estimatedFinish = estimatedFinish
            self.method = method
            self.metadata = metadata
            self.object = .fineTuningJob
        }

        private init(
            id: String,
            createdAt: Int64,
            model: String,
            object: OpenAI.FineTuningJob.Object,
            organizationId: String,
            resultFiles: [String],
            status: OpenAI.FineTuningJob.Status,
            trainingFile: String,
            error: OpenAI.FineTuningJob.ErrorValue?,
            fineTunedModel: String?,
            finishedAt: Int64?,
            hyperparameters: OpenAI.FineTuningJob.Hyperparameters?,
            trainedTokens: Int64?,
            validationFile: String?,
            integrations: [OpenAI.FineTuningIntegration]?,
            seed: Int64?,
            estimatedFinish: Int64?,
            method: OpenAI.FineTuneMethod?,
            metadata: [String: String]?
        ) {
            self.id = id
            self.createdAt = createdAt
            self.model = model
            self.object = object
            self.organizationId = organizationId
            self.resultFiles = resultFiles
            self.status = status
            self.trainingFile = trainingFile
            self.error = error
            self.fineTunedModel = fineTunedModel
            self.finishedAt = finishedAt
            self.hyperparameters = hyperparameters
            self.trainedTokens = trainedTokens
            self.validationFile = validationFile
            self.integrations = integrations
            self.seed = seed
            self.estimatedFinish = estimatedFinish
            self.method = method
            self.metadata = metadata
        }
    }
}

extension OpenAI.FineTuningJob.ErrorValue {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["code", "message"]) { return .object(try OpenAI.FineTuningJob.ErrorValue.Object.coder.parse(json: json)) }
                if json.isObject { return .objectValue(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAI.FineTuningJob.ErrorValue.Object.coder.json(value)
                case .objectValue(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FineTuningJob.ErrorValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var param: String?

        public init(code: String, message: String, param: String? = nil) {
            self.code = code
            self.message = message
            self.param = param
        }
    }
}

extension OpenAI.FineTuningJob.Hyperparameters.BatchSize {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FineTuningJob.Hyperparameters.LearningRateMultiplier {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FineTuningJob.Hyperparameters.NEpochs {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FineTuningJob.Hyperparameters {
    public enum BatchSize: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension OpenAI.FineTuningJob.Hyperparameters {
    public enum LearningRateMultiplier: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension OpenAI.FineTuningJob.Hyperparameters {
    public enum NEpochs: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension OpenAI.FineTuningJob.Object {
    public var description: String { rawValue }
}

extension OpenAI.FineTuningJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating_files": .validatingFiles
            case "queued": .queued
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            case "cancelled": .cancelled
            case "pausing": .pausing
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validatingFiles: "validating_files"
        case .queued: "queued"
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .pausing: "pausing"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension OpenAI.FineTuningJob {
    public enum ErrorValue: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.FineTuningJob.ErrorValue.Object)
        indirect case objectValue(JSON)
        case other(JSON)
    }
}

extension OpenAI.FineTuningJob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hyperparameters: Hashable, Sendable, JSON.Coded {
        public var batchSize: OpenAI.FineTuningJob.Hyperparameters.BatchSize?
        public var learningRateMultiplier: OpenAI.FineTuningJob.Hyperparameters.LearningRateMultiplier?
        public var nEpochs: OpenAI.FineTuningJob.Hyperparameters.NEpochs?

        public init(
            batchSize: OpenAI.FineTuningJob.Hyperparameters.BatchSize? = nil,
            learningRateMultiplier: OpenAI.FineTuningJob.Hyperparameters.LearningRateMultiplier? = nil,
            nEpochs: OpenAI.FineTuningJob.Hyperparameters.NEpochs? = nil
        ) {
            self.batchSize = batchSize
            self.learningRateMultiplier = learningRateMultiplier
            self.nEpochs = nEpochs
        }
    }
}

extension OpenAI.FineTuningJob {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fineTuningJob = "fine_tuning.job"
    }
}

extension OpenAI.FineTuningJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validatingFiles
        case queued
        case running
        case succeeded
        case failed
        case cancelled
        case pausing
        case paused
        case other(String)
    }
}
