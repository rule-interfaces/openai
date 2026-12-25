import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Threads.Runs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            func get(threadId: String, runId: String, _ query: OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListRunStepsResponse
            func get(threadId: String, runId: String, stepId: String, _ query: OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdStepIdQuery) async throws(OpenAI.Failure) -> OpenAI.RunStepObject
        }
    }
}

extension OpenAI.API.Threads.Runs.Steps: HTTP.Interface {}

extension OpenAI.API.Threads.Runs.Steps.GetThreadIdRunIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        "steps"
        HTTP.Query.form(OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.self)
    }
}

extension OpenAI.API.Threads.Runs.Steps.GetThreadIdRunIdStepId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        "steps"
        \.stepId
        HTTP.Query.form(OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdStepIdQuery.self)
    }
}

extension OpenAI.API.Threads.Runs.Steps {
    public enum Request {}
}

extension OpenAI.API.Threads.Runs.Steps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetThreadIdRunIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.Order?
        public var after: String?
        public var before: String?
        @Named("include[]")
        public var include: [String]?

        public init(limit: Int64? = nil, order: OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.Order? = nil, after: String? = nil, before: String? = nil, include: [String]? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.include = include
        }
    }
}

extension OpenAI.API.Threads.Runs.Steps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetThreadIdRunIdStepIdQuery: Hashable, Sendable, Form.Coded {
        @Named("include[]")
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
