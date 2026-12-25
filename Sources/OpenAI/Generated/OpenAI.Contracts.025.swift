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

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evals: Evals.Interface, Sendable {
        public protocol Interface {
            var runs: OpenAI.API.Evals.Runs { get }
            func list(_ query: OpenAI.API.Evals.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.EvalList
            func create(_ request: OpenAI.API.Evals.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Eval
            func get(evalId: String) async throws(OpenAI.Failure) -> OpenAI.Eval
            func update(evalId: String, _ request: OpenAI.API.Evals.Request.Update) async throws(OpenAI.Failure) -> OpenAI.Eval
            func delete(evalId: String) async throws(OpenAI.Failure) -> OpenAI.API.Evals.Reply.Delete
        }
    }
}

extension OpenAI.API.Evals: HTTP.Interface {}

extension OpenAI.API.Evals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        HTTP.Query.form(OpenAI.API.Evals.Request.ListQuery.self)
    }
}

extension OpenAI.API.Evals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/evals"
        HTTP.Body.json(OpenAI.API.Evals.Request.Create.self)
    }
}

extension OpenAI.API.Evals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        \.evalId
    }
}

extension OpenAI.API.Evals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/evals"
        \.evalId
        HTTP.Body.json(OpenAI.API.Evals.Request.Update.self)
    }
}

extension OpenAI.API.Evals.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/evals"
        \.evalId
    }
}

extension OpenAI.API.Evals {
    public enum Request {}
}

extension OpenAI.API.Evals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var order: OpenAI.API.Evals.Request.ListQuery.Order?
        public var orderBy: OpenAI.API.Evals.Request.ListQuery.OrderBy?

        public init(after: String? = nil, limit: Int64? = nil, order: OpenAI.API.Evals.Request.ListQuery.Order? = nil, orderBy: OpenAI.API.Evals.Request.ListQuery.OrderBy? = nil) {
            self.after = after
            self.limit = limit
            self.order = order
            self.orderBy = orderBy
        }
    }
}

extension OpenAI.API.Evals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dataSourceConfig: OpenAI.API.Evals.Request.Create.DataSourceConfig
        public var testingCriteria: [OpenAI.API.Evals.Request.Create.TestingCriteria]
        public var name: String?
        public var metadata: [String: String]?

        public init(
            dataSourceConfig: OpenAI.API.Evals.Request.Create.DataSourceConfig,
            testingCriteria: [OpenAI.API.Evals.Request.Create.TestingCriteria],
            name: String? = nil,
            metadata: [String: String]? = nil
        ) {
            self.dataSourceConfig = dataSourceConfig
            self.testingCriteria = testingCriteria
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Evals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var metadata: [String: String]?

        public init(name: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Evals {
    public enum Reply {}
}

extension OpenAI.API.Evals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool
        public var evalId: String

        public init(object: String, deleted: Bool, evalId: String) {
            self.object = object
            self.deleted = deleted
            self.evalId = evalId
        }
    }
}

extension OpenAI.API.Evals.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Evals.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension OpenAI.API.Evals.Request.Create {
    public enum DataSourceConfig: Hashable, Sendable, JSON.Coded {
        indirect case createEvalCustomDataSourceConfig(OpenAI.CreateEvalCustomDataSourceConfig)
        indirect case createEvalLogsDataSourceConfig(OpenAI.CreateEvalLogsDataSourceConfig)
        indirect case createEvalStoredCompletionsDataSourceConfig(OpenAI.CreateEvalStoredCompletionsDataSourceConfig)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("custom") { return .createEvalCustomDataSourceConfig(try OpenAI.CreateEvalCustomDataSourceConfig.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("logs") { return .createEvalLogsDataSourceConfig(try OpenAI.CreateEvalLogsDataSourceConfig.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("stored_completions") {
                        return .createEvalStoredCompletionsDataSourceConfig(try OpenAI.CreateEvalStoredCompletionsDataSourceConfig.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createEvalCustomDataSourceConfig(let value): try OpenAI.CreateEvalCustomDataSourceConfig.coder.json(value)
                    case .createEvalLogsDataSourceConfig(let value): try OpenAI.CreateEvalLogsDataSourceConfig.coder.json(value)
                    case .createEvalStoredCompletionsDataSourceConfig(let value): try OpenAI.CreateEvalStoredCompletionsDataSourceConfig.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Evals.Request.Create {
    public enum TestingCriteria: Hashable, Sendable, JSON.Coded {
        indirect case createEvalLabelModelGrader(OpenAI.CreateEvalLabelModelGrader)
        indirect case evalGraderStringCheck(OpenAI.EvalGraderStringCheck)
        indirect case evalGraderTextSimilarity(OpenAI.EvalGraderTextSimilarity)
        indirect case evalGraderPython(OpenAI.EvalGraderPython)
        indirect case evalGraderScoreModel(OpenAI.EvalGraderScoreModel)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("label_model") { return .createEvalLabelModelGrader(try OpenAI.CreateEvalLabelModelGrader.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text_similarity") { return .evalGraderTextSimilarity(try OpenAI.EvalGraderTextSimilarity.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("string_check") { return .evalGraderStringCheck(try OpenAI.EvalGraderStringCheck.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("score_model") { return .evalGraderScoreModel(try OpenAI.EvalGraderScoreModel.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("python") { return .evalGraderPython(try OpenAI.EvalGraderPython.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createEvalLabelModelGrader(let value): try OpenAI.CreateEvalLabelModelGrader.coder.json(value)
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
}
