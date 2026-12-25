public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Live {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var content: OpenAI.API.Live.Sessions.Content { get }
            func create(_ request: OpenAI.API.Live.Sessions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.LiveSessionCreateResponse
            func accept(sessionId: String, _ request: OpenAI.API.Live.Sessions.Request.Accept) async throws(OpenAI.Failure)
            func fork(sessionId: String, _ request: OpenAI.API.Live.Sessions.Request.Fork) async throws(OpenAI.Failure) -> OpenAI.LiveCreateResponse
            func hangup(sessionId: String) async throws(OpenAI.Failure)
            func refer(sessionId: String, _ request: OpenAI.API.Live.Sessions.Request.Refer) async throws(OpenAI.Failure)
            func reject(sessionId: String, _ request: OpenAI.API.Live.Sessions.Request.Reject) async throws(OpenAI.Failure)
        }
    }
}

extension OpenAI.API.Live.Sessions: HTTP.Interface {}

extension OpenAI.API.Live.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/live/sessions"
        HTTP.Body.json(OpenAI.API.Live.Sessions.Request.Create.self)
    }
}

extension OpenAI.API.Live.Sessions.Accept: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/live/sessions"
        \.sessionId
        "accept"
        HTTP.Body.json(OpenAI.API.Live.Sessions.Request.Accept.self)
    }
}

extension OpenAI.API.Live.Sessions.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/live/sessions"
        \.sessionId
        "fork"
        HTTP.Body.json(OpenAI.API.Live.Sessions.Request.Fork.self)
    }
}

extension OpenAI.API.Live.Sessions.Hangup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/live/sessions"
        \.sessionId
        "hangup"
    }
}

extension OpenAI.API.Live.Sessions.Refer: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/live/sessions"
        \.sessionId
        "refer"
        HTTP.Body.json(OpenAI.API.Live.Sessions.Request.Refer.self)
    }
}

extension OpenAI.API.Live.Sessions.Reject: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/live/sessions"
        \.sessionId
        "reject"
        HTTP.Body.json(OpenAI.API.Live.Sessions.Request.Reject.self)
    }
}

extension OpenAI.API.Live.Sessions {
    public enum Request {}
}

extension OpenAI.API.Live.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var session: OpenAI.LiveMediaSessionCreateParams
        public var transport: OpenAI.API.Live.Sessions.Request.Create.Transport

        public init(session: OpenAI.LiveMediaSessionCreateParams, transport: OpenAI.API.Live.Sessions.Request.Create.Transport) {
            self.session = session
            self.transport = transport
        }
    }
}

extension OpenAI.API.Live.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accept: Hashable, Sendable, JSON.Coded {
        public var session: OpenAI.LiveCallAcceptSession

        public init(session: OpenAI.LiveCallAcceptSession) {
            self.session = session
        }
    }
}

extension OpenAI.API.Live.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var transport: OpenAI.LiveWebRTCTransport
        public var session: OpenAI.LiveMediaSessionForkParams?

        public init(transport: OpenAI.LiveWebRTCTransport, session: OpenAI.LiveMediaSessionForkParams? = nil) {
            self.transport = transport
            self.session = session
        }
    }
}

extension OpenAI.API.Live.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refer: Hashable, Sendable, JSON.Coded {
        public var targetUri: String

        public init(targetUri: String) {
            self.targetUri = targetUri
        }
    }
}

extension OpenAI.API.Live.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reject: Hashable, Sendable, JSON.Coded {
        public var statusCode: Int64

        public init(statusCode: Int64) {
            self.statusCode = statusCode
        }
    }
}

extension OpenAI.API.Live.Sessions.Request.Create {
    public enum Transport: Hashable, Sendable, JSON.Coded {
        indirect case liveWebRTCTransport(OpenAI.LiveWebRTCTransport)
        indirect case liveSIPTransport(OpenAI.LiveSIPTransport)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("sip") { return .liveSIPTransport(try OpenAI.LiveSIPTransport.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("webrtc") { return .liveWebRTCTransport(try OpenAI.LiveWebRTCTransport.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveWebRTCTransport(let value): try OpenAI.LiveWebRTCTransport.coder.json(value)
                    case .liveSIPTransport(let value): try OpenAI.LiveSIPTransport.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
