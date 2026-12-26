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
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts3.Evals.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutputItems: OutputItems.Interface, Sendable {
        public protocol Interface {
            func list(evalId: String, runId: String, _ query: OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.EvalRunOutputItemList
            func get(evalId: String, runId: String, outputItemId: String) async throws(OpenAI.Failure) -> OpenAI.EvalRunOutputItem
        }
    }
}

extension OpenAIContracts3.Evals.Runs.OutputItems: HTTP.Interface {}

extension OpenAIContracts3.Evals.Runs.OutputItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        \.evalId
        "runs"
        \.runId
        "output_items"
        HTTP.Query.form(OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.self)
    }
}

extension OpenAIContracts3.Evals.Runs.OutputItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/evals"
        \.evalId
        "runs"
        \.runId
        "output_items"
        \.outputItemId
    }
}

extension OpenAIContracts3.Evals.Runs.OutputItems {
    public enum Request {}
}

extension OpenAIContracts3.Evals.Runs.OutputItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var status: OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Status?
        public var order: OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Order?

        public init(
            after: String? = nil,
            limit: Int64? = nil,
            status: OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Status? = nil,
            order: OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Order? = nil
        ) {
            self.after = after
            self.limit = limit
            self.status = status
            self.order = order
        }
    }
}

extension OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fail
        case pass
    }
}

extension OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
