import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAIContracts4.Agents.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(sessionId: String, _ query: OpenAIContracts4.Agents.Sessions.Events.Request.GetQuery) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.SessionEvent, OpenAI.Failure>
            func update(
                sessionId: String,
                _ headers: OpenAIContracts4.Agents.Sessions.Events.Request.UpdateHeaders,
                _ request: OpenAIContracts4.Agents.Sessions.Events.Request.Update
            ) async throws(OpenAI.Failure)
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Events: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.Events.Get: HTTP.Streaming {
    public typealias Part = OpenAI.SessionEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "events"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(OpenAIContracts4.Agents.Sessions.Events.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension OpenAIContracts4.Agents.Sessions.Events.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/sessions"
        \.sessionId
        "events"
        HTTP.Header.record(OpenAIContracts4.Agents.Sessions.Events.Request.UpdateHeaders.self)
        HTTP.Body.json(OpenAIContracts4.Agents.Sessions.Events.Request.Update.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Events {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Sessions.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeObfuscation: Bool?

        public init(includeObfuscation: Bool? = nil) {
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Events.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var events: [OpenAI.SessionInputParam]

        public init(events: [OpenAI.SessionInputParam]) {
            self.events = events
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Events.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts4.Agents.Sessions.Events.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
