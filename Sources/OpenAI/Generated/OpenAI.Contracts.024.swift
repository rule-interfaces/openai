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

extension OpenAI.API.Evals {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var outputItems: OpenAI.API.Evals.Runs.OutputItems { get }
            func list(evalId: String, _ query: OpenAI.API.Evals.Runs.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.EvalRunList
            func create(evalId: String, _ request: OpenAI.API.Evals.Runs.Request.Create) async throws(OpenAI.Failure) -> OpenAI.EvalRun
            func get(evalId: String, runId: String) async throws(OpenAI.Failure) -> OpenAI.EvalRun
            func delete(evalId: String, runId: String) async throws(OpenAI.Failure) -> OpenAI.API.Evals.Runs.Reply.Delete
            func cancel(evalId: String, runId: String) async throws(OpenAI.Failure) -> OpenAI.EvalRun
        }
    }
}

extension OpenAI.API.Evals.Runs: HTTP.Interface {}

extension OpenAI.API.Evals.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        \.evalId
        "runs"
        HTTP.Query.form(OpenAI.API.Evals.Runs.Request.ListQuery.self)
    }
}

extension OpenAI.API.Evals.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/evals"
        \.evalId
        "runs"
        HTTP.Body.json(OpenAI.API.Evals.Runs.Request.Create.self)
    }
}

extension OpenAI.API.Evals.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        \.evalId
        "runs"
        \.runId
    }
}

extension OpenAI.API.Evals.Runs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/evals"
        \.evalId
        "runs"
        \.runId
    }
}

extension OpenAI.API.Evals.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/evals"
        \.evalId
        "runs"
        \.runId
        "cancel"
    }
}

extension OpenAI.API.Evals.Runs {
    public enum Request {}
}

extension OpenAI.API.Evals.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var order: OpenAI.API.Evals.Runs.Request.ListQuery.Order?
        public var status: OpenAI.API.Evals.Runs.Request.ListQuery.Status?

        public init(after: String? = nil, limit: Int64? = nil, order: OpenAI.API.Evals.Runs.Request.ListQuery.Order? = nil, status: OpenAI.API.Evals.Runs.Request.ListQuery.Status? = nil) {
            self.after = after
            self.limit = limit
            self.order = order
            self.status = status
        }
    }
}

extension OpenAI.API.Evals.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dataSource: OpenAI.API.Evals.Runs.Request.Create.DataSource
        public var name: String?
        public var metadata: [String: String]?

        public init(dataSource: OpenAI.API.Evals.Runs.Request.Create.DataSource, name: String? = nil, metadata: [String: String]? = nil) {
            self.dataSource = dataSource
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Evals.Runs {
    public enum Reply {}
}

extension OpenAI.API.Evals.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var deleted: Bool?
        public var runId: String?

        public init(object: String? = nil, deleted: Bool? = nil, runId: String? = nil) {
            self.object = object
            self.deleted = deleted
            self.runId = runId
        }
    }
}

extension OpenAI.API.Evals.Runs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Evals.Runs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded {
        case queued
        case inProgress = "in_progress"
        case completed
        case canceled
        case failed
    }
}

extension OpenAI.API.Evals.Runs.Request.Create {
    public enum DataSource: Hashable, Sendable, JSON.Coded {
        indirect case createEvalJsonlRunDataSource(OpenAI.CreateEvalJsonlRunDataSource)
        indirect case createEvalCompletionsRunDataSource(OpenAI.CreateEvalCompletionsRunDataSource)
        indirect case createEvalResponsesRunDataSource(OpenAI.CreateEvalResponsesRunDataSource)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("jsonl") { return .createEvalJsonlRunDataSource(try OpenAI.CreateEvalJsonlRunDataSource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("completions") { return .createEvalCompletionsRunDataSource(try OpenAI.CreateEvalCompletionsRunDataSource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("responses") { return .createEvalResponsesRunDataSource(try OpenAI.CreateEvalResponsesRunDataSource.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createEvalJsonlRunDataSource(let value): try OpenAI.CreateEvalJsonlRunDataSource.coder.json(value)
                    case .createEvalCompletionsRunDataSource(let value): try OpenAI.CreateEvalCompletionsRunDataSource.coder.json(value)
                    case .createEvalResponsesRunDataSource(let value): try OpenAI.CreateEvalResponsesRunDataSource.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
