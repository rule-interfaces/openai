public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Eval: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.Eval.Object
        public var id: String
        public var name: String
        public var dataSourceConfig: OpenAI.Eval.DataSourceConfig
        public var testingCriteria: [OpenAI.Eval.TestingCriteria]
        public var createdAt: Int64
        public var metadata: [String: String]?

        public init(id: String, name: String, dataSourceConfig: OpenAI.Eval.DataSourceConfig, testingCriteria: [OpenAI.Eval.TestingCriteria], createdAt: Int64, metadata: [String: String]? = nil) {
            self.id = id
            self.name = name
            self.dataSourceConfig = dataSourceConfig
            self.testingCriteria = testingCriteria
            self.createdAt = createdAt
            self.metadata = metadata
            self.object = .eval
        }

        private init(
            object: OpenAI.Eval.Object,
            id: String,
            name: String,
            dataSourceConfig: OpenAI.Eval.DataSourceConfig,
            testingCriteria: [OpenAI.Eval.TestingCriteria],
            createdAt: Int64,
            metadata: [String: String]?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.dataSourceConfig = dataSourceConfig
            self.testingCriteria = testingCriteria
            self.createdAt = createdAt
            self.metadata = metadata
        }
    }
}

extension OpenAI.Eval.Object {
    public var description: String { rawValue }
}

extension OpenAI.Eval.DataSourceConfig {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom") { return .evalCustomDataSourceConfig(try OpenAI.EvalCustomDataSourceConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("logs") { return .evalLogsDataSourceConfig(try OpenAI.EvalLogsDataSourceConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stored_completions") {
                    return .evalStoredCompletionsDataSourceConfig(try OpenAI.EvalStoredCompletionsDataSourceConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalCustomDataSourceConfig(let value): try OpenAI.EvalCustomDataSourceConfig.coder.json(value)
                case .evalLogsDataSourceConfig(let value): try OpenAI.EvalLogsDataSourceConfig.coder.json(value)
                case .evalStoredCompletionsDataSourceConfig(let value): try OpenAI.EvalStoredCompletionsDataSourceConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Eval.TestingCriteria {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("label_model") { return .evalGraderLabelModel(try OpenAI.EvalGraderLabelModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_similarity") { return .evalGraderTextSimilarity(try OpenAI.EvalGraderTextSimilarity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string_check") { return .evalGraderStringCheck(try OpenAI.EvalGraderStringCheck.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score_model") { return .evalGraderScoreModel(try OpenAI.EvalGraderScoreModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("python") { return .evalGraderPython(try OpenAI.EvalGraderPython.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalGraderLabelModel(let value): try OpenAI.EvalGraderLabelModel.coder.json(value)
                case .evalGraderStringCheck(let value): try OpenAI.EvalGraderStringCheck.coder.json(value)
                case .evalGraderTextSimilarity(let value): try OpenAI.EvalGraderTextSimilarity.coder.json(value)
                case .evalGraderPython(let value): try OpenAI.EvalGraderPython.coder.json(value)
                case .evalGraderScoreModel(let value): try OpenAI.EvalGraderScoreModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Eval {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eval
    }
}

extension OpenAI.Eval {
    public enum DataSourceConfig: Hashable, Sendable, JSON.Coded {
        indirect case evalCustomDataSourceConfig(OpenAI.EvalCustomDataSourceConfig)
        indirect case evalLogsDataSourceConfig(OpenAI.EvalLogsDataSourceConfig)
        indirect case evalStoredCompletionsDataSourceConfig(OpenAI.EvalStoredCompletionsDataSourceConfig)
        case other(JSON)
    }
}

extension OpenAI.Eval {
    public enum TestingCriteria: Hashable, Sendable, JSON.Coded {
        indirect case evalGraderLabelModel(OpenAI.EvalGraderLabelModel)
        indirect case evalGraderStringCheck(OpenAI.EvalGraderStringCheck)
        indirect case evalGraderTextSimilarity(OpenAI.EvalGraderTextSimilarity)
        indirect case evalGraderPython(OpenAI.EvalGraderPython)
        indirect case evalGraderScoreModel(OpenAI.EvalGraderScoreModel)
        case other(JSON)
    }
}
