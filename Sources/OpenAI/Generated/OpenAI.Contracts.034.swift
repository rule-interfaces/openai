public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.FineTuning {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var checkpoints: OpenAI.API.FineTuning.Jobs.Checkpoints { get }
            var events: OpenAI.API.FineTuning.Jobs.Events { get }
            func list(_ query: OpenAI.API.FineTuning.Jobs.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListPaginatedFineTuningJobsResponse
            func create(_ request: OpenAI.API.FineTuning.Jobs.Request.Create) async throws(OpenAI.Failure) -> OpenAI.FineTuningJob
            func get(fineTuningJobId: String) async throws(OpenAI.Failure) -> OpenAI.FineTuningJob
            func cancel(fineTuningJobId: String) async throws(OpenAI.Failure) -> OpenAI.FineTuningJob
            func pause(fineTuningJobId: String) async throws(OpenAI.Failure) -> OpenAI.FineTuningJob
            func resume(fineTuningJobId: String) async throws(OpenAI.Failure) -> OpenAI.FineTuningJob
        }
    }
}

extension OpenAI.API.FineTuning.Jobs: HTTP.Interface {}

extension OpenAI.API.FineTuning.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fine_tuning/jobs"
        HTTP.Query.form(OpenAI.API.FineTuning.Jobs.Request.ListQuery.self)
    }
}

extension OpenAI.API.FineTuning.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fine_tuning/jobs"
        HTTP.Body.json(OpenAI.API.FineTuning.Jobs.Request.Create.self)
    }
}

extension OpenAI.API.FineTuning.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fine_tuning/jobs"
        \.fineTuningJobId
    }
}

extension OpenAI.API.FineTuning.Jobs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fine_tuning/jobs"
        \.fineTuningJobId
        "cancel"
    }
}

extension OpenAI.API.FineTuning.Jobs.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fine_tuning/jobs"
        \.fineTuningJobId
        "pause"
    }
}

extension OpenAI.API.FineTuning.Jobs.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fine_tuning/jobs"
        \.fineTuningJobId
        "resume"
    }
}

extension OpenAI.API.FineTuning.Jobs {
    public enum Request {}
}

extension OpenAI.API.FineTuning.Jobs.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var metadata: [String: String]?

        public init(after: String? = nil, limit: Int64? = nil, metadata: [String: String]? = nil) {
            self.after = after
            self.limit = limit
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.FineTuning.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.API.FineTuning.Jobs.Request.Create.Model
        public var trainingFile: String
        public var hyperparameters: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters?
        public var suffix: String?
        public var validationFile: String?
        public var integrations: [OpenAI.API.FineTuning.Jobs.Request.Create.Integrations]?
        public var seed: Int64?
        public var method: OpenAI.FineTuneMethod?
        public var metadata: [String: String]?

        public init(
            model: OpenAI.API.FineTuning.Jobs.Request.Create.Model,
            trainingFile: String,
            hyperparameters: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters? = nil,
            suffix: String? = nil,
            validationFile: String? = nil,
            integrations: [OpenAI.API.FineTuning.Jobs.Request.Create.Integrations]? = nil,
            seed: Int64? = nil,
            method: OpenAI.FineTuneMethod? = nil,
            metadata: [String: String]? = nil
        ) {
            self.model = model
            self.trainingFile = trainingFile
            self.hyperparameters = hyperparameters
            self.suffix = suffix
            self.validationFile = validationFile
            self.integrations = integrations
            self.seed = seed
            self.method = method
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.FineTuning.Jobs.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gpt41Mini202504MinusOne4
        case babbage002
        case davinci002
        case gpt35Turbo
        case gpt4OMini
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "gpt-4.1-mini-2025-04-14": .gpt41Mini202504MinusOne4
                case "babbage-002": .babbage002
                case "davinci-002": .davinci002
                case "gpt-3.5-turbo": .gpt35Turbo
                case "gpt-4o-mini": .gpt4OMini
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gpt41Mini202504MinusOne4: "gpt-4.1-mini-2025-04-14"
            case .babbage002: "babbage-002"
            case .davinci002: "davinci-002"
            case .gpt35Turbo: "gpt-3.5-turbo"
            case .gpt4OMini: "gpt-4o-mini"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters {
    public enum BatchSize: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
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
}

extension OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters {
    public enum LearningRateMultiplier: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case number(Double)
        case other(JSON)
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
}

extension OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters {
    public enum NEpochs: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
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
}

extension OpenAI.API.FineTuning.Jobs.Request.Create.Integrations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Wandb: Hashable, Sendable, JSON.Coded {
        public var project: String
        public var name: String?
        public var entity: String?
        public var tags: [String]?

        public init(project: String, name: String? = nil, entity: String? = nil, tags: [String]? = nil) {
            self.project = project
            self.name = name
            self.entity = entity
            self.tags = tags
        }
    }
}

extension OpenAI.API.FineTuning.Jobs.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.FineTuning.Jobs.Request.Create.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("gpt-4.1-mini-2025-04-14"), .string("babbage-002"), .string("davinci-002"), .string("gpt-3.5-turbo"), .string("gpt-4o-mini")].contains(json) {
                        return .choice(try OpenAI.API.FineTuning.Jobs.Request.Create.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.FineTuning.Jobs.Request.Create.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.FineTuning.Jobs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hyperparameters: Hashable, Sendable, JSON.Coded {
        public var batchSize: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters.BatchSize?
        public var learningRateMultiplier: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters.LearningRateMultiplier?
        public var nEpochs: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters.NEpochs?

        public init(
            batchSize: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters.BatchSize? = nil,
            learningRateMultiplier: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters.LearningRateMultiplier? = nil,
            nEpochs: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters.NEpochs? = nil
        ) {
            self.batchSize = batchSize
            self.learningRateMultiplier = learningRateMultiplier
            self.nEpochs = nEpochs
        }
    }
}

extension OpenAI.API.FineTuning.Jobs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integrations: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var wandb: OpenAI.API.FineTuning.Jobs.Request.Create.Integrations.Wandb

        public init(type: String, wandb: OpenAI.API.FineTuning.Jobs.Request.Create.Integrations.Wandb) {
            self.type = type
            self.wandb = wandb
        }
    }
}
