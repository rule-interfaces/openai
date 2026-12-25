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

extension OpenAI.API.Agents.Automations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invocations: Invocations.Interface, Sendable {
        public protocol Interface {
            func list(automationId: String, _ query: OpenAI.API.Agents.Automations.Invocations.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.API.Agents.Automations.Invocations.Reply.List
            func create(automationId: String) async throws(OpenAI.Failure) -> OpenAI.AutomationInvocationResource
            func get(automationId: String, invocationId: String) async throws(OpenAI.Failure) -> OpenAI.AutomationInvocationResource
        }
    }
}

extension OpenAI.API.Agents.Automations.Invocations: HTTP.Interface {}

extension OpenAI.API.Agents.Automations.Invocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/automations"
        \.automationId
        "invocations"
        HTTP.Query.form(OpenAI.API.Agents.Automations.Invocations.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Automations.Invocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/automations"
        \.automationId
        "invocations"
    }
}

extension OpenAI.API.Agents.Automations.Invocations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/automations"
        \.automationId
        "invocations"
        \.invocationId
    }
}

extension OpenAI.API.Agents.Automations.Invocations {
    public enum Request {}
}

extension OpenAI.API.Agents.Automations.Invocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Automations.Invocations.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Automations.Invocations.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Agents.Automations.Invocations {
    public enum Reply {}
}

extension OpenAI.API.Agents.Automations.Invocations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.AutomationInvocationResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.AutomationInvocationResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.API.Agents.Automations.Invocations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
