public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Agents.Sessions.Subagents {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Turns: Turns.Interface, Sendable {
        public protocol Interface {
            var items: OpenAI.API.Agents.Sessions.Subagents.Turns.Items { get }
            func list(sessionId: String, subagentId: String, _ query: OpenAI.API.Agents.Sessions.Subagents.Turns.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SessionTurnListResource
            func get(sessionId: String, subagentId: String, turnId: String) async throws(OpenAI.Failure) -> OpenAI.TurnResource
        }
    }
}

extension OpenAI.API.Agents.Sessions.Subagents.Turns: HTTP.Interface {}

extension OpenAI.API.Agents.Sessions.Subagents.Turns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        \.subagentId
        "turns"
        HTTP.Query.form(OpenAI.API.Agents.Sessions.Subagents.Turns.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Sessions.Subagents.Turns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        \.subagentId
        "turns"
        \.turnId
    }
}

extension OpenAI.API.Agents.Sessions.Subagents.Turns {
    public enum Request {}
}

extension OpenAI.API.Agents.Sessions.Subagents.Turns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Sessions.Subagents.Turns.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Sessions.Subagents.Turns.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Agents.Sessions.Subagents.Turns.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
