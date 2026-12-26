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
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts4.Agents.Sessions.Outcomes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            func list(
                sessionId: String,
                outcomeId: String,
                _ query: OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery
            ) async throws(OpenAI.Failure) -> OpenAI.OutcomeEvaluationListResource
            func get(sessionId: String, outcomeId: String, evaluationId: String) async throws(OpenAI.Failure) -> OpenAI.OutcomeEvaluationResource
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "outcomes"
        \.outcomeId
        "evaluations"
        HTTP.Query.form(OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "outcomes"
        \.outcomeId
        "evaluations"
        \.evaluationId
    }
}

extension OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
