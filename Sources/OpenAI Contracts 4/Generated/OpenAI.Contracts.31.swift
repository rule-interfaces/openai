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
public import OpenAI_Types_5

extension OpenAIContracts4.Agents.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subagents: Subagents.Interface, Sendable {
        public protocol Interface {
            var items: OpenAIContracts4.Agents.Sessions.Subagents.Items { get }
            var turns: OpenAIContracts4.Agents.Sessions.Subagents.Turns { get }
            func list(sessionId: String, _ query: OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAIContracts4.Agents.Sessions.Subagents.Reply.List
            func get(sessionId: String, subagentId: String) async throws(OpenAI.Failure) -> OpenAI.SubagentResource
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.Subagents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        HTTP.Query.form(OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "subagents"
        \.subagentId
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents {
    public enum Reply {}
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let object: OpenAIContracts4.Agents.Sessions.Subagents.Reply.List.Object
        public var data: [OpenAI.SubagentResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.SubagentResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(object: OpenAIContracts4.Agents.Sessions.Subagents.Reply.List.Object, data: [OpenAI.SubagentResource], hasMore: Bool, firstId: String?, lastId: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Reply.List.Object {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Sessions.Subagents.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
