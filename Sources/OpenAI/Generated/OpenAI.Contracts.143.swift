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

extension OpenAI.API.Agents {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            var invocations: OpenAI.API.Agents.Automations.Invocations { get }
            func list(_ query: OpenAI.API.Agents.Automations.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.API.Agents.Automations.Reply.List
            func create(_ request: OpenAI.CreateAutomationParams) async throws(OpenAI.Failure) -> OpenAI.AutomationResource
            func get(automationId: String) async throws(OpenAI.Failure) -> OpenAI.AutomationResource
            func update(automationId: String, _ request: OpenAI.API.Agents.Automations.Request.Update) async throws(OpenAI.Failure) -> OpenAI.AutomationResource
            func delete(automationId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedAutomationResource
            func pause(automationId: String) async throws(OpenAI.Failure) -> OpenAI.AutomationResource
            func resume(automationId: String) async throws(OpenAI.Failure) -> OpenAI.AutomationResource
        }
    }
}

extension OpenAI.API.Agents.Automations: HTTP.Interface {}

extension OpenAI.API.Agents.Automations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/automations"
        HTTP.Query.form(OpenAI.API.Agents.Automations.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Automations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/automations"
        HTTP.Body.json(OpenAI.CreateAutomationParams.self)
    }
}

extension OpenAI.API.Agents.Automations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/automations"
        \.automationId
    }
}

extension OpenAI.API.Agents.Automations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/automations"
        \.automationId
        HTTP.Body.json(OpenAI.API.Agents.Automations.Request.Update.self)
    }
}

extension OpenAI.API.Agents.Automations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/automations"
        \.automationId
    }
}

extension OpenAI.API.Agents.Automations.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/automations"
        \.automationId
        "pause"
    }
}

extension OpenAI.API.Agents.Automations.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/automations"
        \.automationId
        "resume"
    }
}

extension OpenAI.API.Agents.Automations {
    public enum Request {}
}

extension OpenAI.API.Agents.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Automations.Request.ListQuery.Order?
        public var after: String?
        public var sessionId: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Automations.Request.ListQuery.Order? = nil, after: String? = nil, sessionId: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.sessionId = sessionId
        }
    }
}

extension OpenAI.API.Agents.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var target: OpenAI.AutomationTargetParam?
        public var metadata: [String: String]?
        public var expression: String?
        public var timezone: String?
        public var runAt: Int64?

        public init(name: String? = nil, target: OpenAI.AutomationTargetParam? = nil, metadata: [String: String]? = nil, expression: String? = nil, timezone: String? = nil, runAt: Int64? = nil) {
            self.name = name
            self.target = target
            self.metadata = metadata
            self.expression = expression
            self.timezone = timezone
            self.runAt = runAt
        }
    }
}

extension OpenAI.API.Agents.Automations {
    public enum Reply {}
}

extension OpenAI.API.Agents.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.AutomationResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.AutomationResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.API.Agents.Automations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
