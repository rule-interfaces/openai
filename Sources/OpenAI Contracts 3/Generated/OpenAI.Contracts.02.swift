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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts3.Evals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var outputItems: OpenAIContracts3.Evals.Runs.OutputItems { get }
            func list(evalId: String, _ query: OpenAIContracts3.Evals.Runs.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.EvalRunList
            func create(evalId: String, _ request: OpenAIContracts3.Evals.Runs.Request.Create) async throws(OpenAI.Failure) -> OpenAI.EvalRun
            func get(evalId: String, runId: String) async throws(OpenAI.Failure) -> OpenAI.EvalRun
            func delete(evalId: String, runId: String) async throws(OpenAI.Failure) -> OpenAIContracts3.Evals.Runs.Reply.Delete
            func cancel(evalId: String, runId: String) async throws(OpenAI.Failure) -> OpenAI.EvalRun
        }
    }
}

extension OpenAIContracts3.Evals.Runs: HTTP.Interface {}

extension OpenAIContracts3.Evals.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        \.evalId
        "runs"
        HTTP.Query.form(OpenAIContracts3.Evals.Runs.Request.ListQuery.self)
    }
}

extension OpenAIContracts3.Evals.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/evals"
        \.evalId
        "runs"
        HTTP.Body.json(OpenAIContracts3.Evals.Runs.Request.Create.self)
    }
}

extension OpenAIContracts3.Evals.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        \.evalId
        "runs"
        \.runId
    }
}

extension OpenAIContracts3.Evals.Runs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/evals"
        \.evalId
        "runs"
        \.runId
    }
}

extension OpenAIContracts3.Evals.Runs.Cancel: HTTP.Operation {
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

extension OpenAIContracts3.Evals.Runs {
    public enum Request {}
}

extension OpenAIContracts3.Evals.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var order: OpenAIContracts3.Evals.Runs.Request.ListQuery.Order?
        public var status: OpenAIContracts3.Evals.Runs.Request.ListQuery.Status?

        public init(after: String? = nil, limit: Int64? = nil, order: OpenAIContracts3.Evals.Runs.Request.ListQuery.Order? = nil, status: OpenAIContracts3.Evals.Runs.Request.ListQuery.Status? = nil) {
            self.after = after
            self.limit = limit
            self.order = order
            self.status = status
        }
    }
}

extension OpenAIContracts3.Evals.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dataSource: OpenAIContracts3.Evals.Runs.Request.Create.DataSource
        public var name: String?
        public var metadata: [String: String]?

        public init(dataSource: OpenAIContracts3.Evals.Runs.Request.Create.DataSource, name: String? = nil, metadata: [String: String]? = nil) {
            self.dataSource = dataSource
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Evals.Runs {
    public enum Reply {}
}

extension OpenAIContracts3.Evals.Runs.Reply {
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

extension OpenAIContracts3.Evals.Runs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Evals.Runs.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Evals.Runs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts3.Evals.Runs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case inProgress = "in_progress"
        case completed
        case canceled
        case failed
    }
}

extension OpenAIContracts3.Evals.Runs.Request.Create.DataSource {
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

extension OpenAIContracts3.Evals.Runs.Request.Create {
    public enum DataSource: Hashable, Sendable, JSON.Coded {
        indirect case createEvalJsonlRunDataSource(OpenAI.CreateEvalJsonlRunDataSource)
        indirect case createEvalCompletionsRunDataSource(OpenAI.CreateEvalCompletionsRunDataSource)
        indirect case createEvalResponsesRunDataSource(OpenAI.CreateEvalResponsesRunDataSource)
        case other(JSON)
    }
}
