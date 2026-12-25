public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Realtime {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Realtime.ClientSecrets.Request.Create) async throws(OpenAI.Failure) -> OpenAI.RealtimeCreateClientSecretResponse
        }
    }
}

extension OpenAI.API.Realtime.ClientSecrets: HTTP.Interface {}

extension OpenAI.API.Realtime.ClientSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/client_secrets"
        HTTP.Body.json(OpenAI.API.Realtime.ClientSecrets.Request.Create.self)
    }
}

extension OpenAI.API.Realtime.ClientSecrets {
    public enum Request {}
}

extension OpenAI.API.Realtime.ClientSecrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiresAfter: OpenAI.API.Realtime.ClientSecrets.Request.Create.ExpiresAfter?
        public var session: OpenAI.API.Realtime.ClientSecrets.Request.Create.Session?

        public init(expiresAfter: OpenAI.API.Realtime.ClientSecrets.Request.Create.ExpiresAfter? = nil, session: OpenAI.API.Realtime.ClientSecrets.Request.Create.Session? = nil) {
            self.expiresAfter = expiresAfter
            self.session = session
        }
    }
}

extension OpenAI.API.Realtime.ClientSecrets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
        public var seconds: Int64?

        public init(anchor: String? = nil, seconds: Int64? = nil) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension OpenAI.API.Realtime.ClientSecrets.Request.Create {
    public enum Session: Hashable, Sendable, JSON.Coded {
        indirect case realtimeSessionCreateRequestGA(OpenAI.RealtimeSessionCreateRequestGA)
        indirect case realtimeTranscriptionSessionCreateRequestGA(OpenAI.RealtimeTranscriptionSessionCreateRequestGA)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("realtime") { return .realtimeSessionCreateRequestGA(try OpenAI.RealtimeSessionCreateRequestGA.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("transcription") {
                        return .realtimeTranscriptionSessionCreateRequestGA(try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .realtimeSessionCreateRequestGA(let value): try OpenAI.RealtimeSessionCreateRequestGA.coder.json(value)
                    case .realtimeTranscriptionSessionCreateRequestGA(let value): try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
