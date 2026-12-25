import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Agents.Sessions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(sessionId: String, _ query: OpenAI.API.Agents.Sessions.Events.Request.GetQuery) async throws(OpenAI.Failure) -> String
            func update(sessionId: String, _ headers: OpenAI.API.Agents.Sessions.Events.Request.UpdateHeaders, _ request: OpenAI.API.Agents.Sessions.Events.Request.Update) async throws(OpenAI.Failure)
        }
    }
}

extension OpenAI.API.Agents.Sessions.Events: HTTP.Interface {}

extension OpenAI.API.Agents.Sessions.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "events"
        HTTP.Query.form(OpenAI.API.Agents.Sessions.Events.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: OpenAI.Failure.refusal)
    }
}

extension OpenAI.API.Agents.Sessions.Events.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/sessions"
        \.sessionId
        "events"
        HTTP.Header.record(OpenAI.API.Agents.Sessions.Events.Request.UpdateHeaders.self)
        HTTP.Body.json(OpenAI.API.Agents.Sessions.Events.Request.Update.self)
    }
}

extension OpenAI.API.Agents.Sessions.Events {
    public enum Request {}
}

extension OpenAI.API.Agents.Sessions.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeObfuscation: Bool?

        public init(includeObfuscation: Bool? = nil) {
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension OpenAI.API.Agents.Sessions.Events.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }

        public static var names: [String] { ["Idempotency-Key"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(idempotencyKey: values.idempotencyKey)
        }

        public var values: Values { .init(idempotencyKey: idempotencyKey) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("Idempotency-Key")
            public var idempotencyKey: String?

            public init(idempotencyKey: String? = nil) {
                self.idempotencyKey = idempotencyKey
            }
        }
    }
}

extension OpenAI.API.Agents.Sessions.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var events: [OpenAI.SessionInputParam]

        public init(events: [OpenAI.SessionInputParam]) {
            self.events = events
        }
    }
}
