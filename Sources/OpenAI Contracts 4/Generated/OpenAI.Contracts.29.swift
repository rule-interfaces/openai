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

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                sessionId: String,
                subagentId: String,
                turnId: String,
                _ query: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery
            ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        \.subagentId
        "turns"
        \.turnId
        "items"
        HTTP.Query.form(OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
