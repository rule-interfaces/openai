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

extension OpenAI.API.Agents.Sessions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subagents: Subagents.Interface, Sendable {
        public protocol Interface {
            var items: OpenAI.API.Agents.Sessions.Subagents.Items { get }
            var turns: OpenAI.API.Agents.Sessions.Subagents.Turns { get }
            func list(sessionId: String, _ query: OpenAI.API.Agents.Sessions.Subagents.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.API.Agents.Sessions.Subagents.Reply.List
            func get(sessionId: String, subagentId: String) async throws(OpenAI.Failure) -> OpenAI.SubagentResource
        }
    }
}

extension OpenAI.API.Agents.Sessions.Subagents: HTTP.Interface {}

extension OpenAI.API.Agents.Sessions.Subagents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        HTTP.Query.form(OpenAI.API.Agents.Sessions.Subagents.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Sessions.Subagents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        \.subagentId
    }
}

extension OpenAI.API.Agents.Sessions.Subagents {
    public enum Request {}
}

extension OpenAI.API.Agents.Sessions.Subagents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Sessions.Subagents.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Sessions.Subagents.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Agents.Sessions.Subagents {
    public enum Reply {}
}

extension OpenAI.API.Agents.Sessions.Subagents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SubagentResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.SubagentResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.API.Agents.Sessions.Subagents.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
