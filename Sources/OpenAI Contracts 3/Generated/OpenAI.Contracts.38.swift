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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAIContracts3.Threads.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            func get(threadId: String, runId: String, _ query: OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListRunStepsResponse
            func get(
                threadId: String,
                runId: String,
                stepId: String,
                _ query: OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdStepIdQuery
            ) async throws(OpenAI.Failure) -> OpenAI.RunStepObject
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Steps: HTTP.Interface {}

extension OpenAIContracts3.Threads.Runs.Steps.GetThreadIdRunIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        "steps"
        HTTP.Query.form(OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.self)
    }
}

extension OpenAIContracts3.Threads.Runs.Steps.GetThreadIdRunIdStepId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        "steps"
        \.stepId
        HTTP.Query.form(OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdStepIdQuery.self)
    }
}

extension OpenAIContracts3.Threads.Runs.Steps {
    public enum Request {}
}

extension OpenAIContracts3.Threads.Runs.Steps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetThreadIdRunIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.Order?
        public var after: String?
        public var before: String?
        @Named("include[]")
        public var include: [String]?

        public init(
            limit: Int64? = nil,
            order: OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil,
            include: [String]? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.include = include
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Steps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetThreadIdRunIdStepIdQuery: Hashable, Sendable, Form.Coded {
        @Named("include[]")
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
