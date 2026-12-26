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

extension OpenAIContracts4.Agents.Sessions.Subagents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Turns: Turns.Interface, Sendable {
        public protocol Interface {
            var items: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items { get }
            func list(sessionId: String, subagentId: String, _ query: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SessionTurnListResource
            func get(sessionId: String, subagentId: String, turnId: String) async throws(OpenAI.Failure) -> OpenAI.TurnResource
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        \.subagentId
        "turns"
        HTTP.Query.form(OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Get: HTTP.Operation {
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

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
