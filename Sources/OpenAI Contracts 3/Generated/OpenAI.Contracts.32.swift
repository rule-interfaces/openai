import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts3.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts3.Realtime.ClientSecrets.Request.Create) async throws(OpenAI.Failure) -> OpenAI.RealtimeCreateClientSecretResponse
        }
    }
}

extension OpenAIContracts3.Realtime.ClientSecrets: HTTP.Interface {}

extension OpenAIContracts3.Realtime.ClientSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/client_secrets"
        HTTP.Body.json(OpenAIContracts3.Realtime.ClientSecrets.Request.Create.self)
    }
}

extension OpenAIContracts3.Realtime.ClientSecrets {
    public enum Request {}
}

extension OpenAIContracts3.Realtime.ClientSecrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiresAfter: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter?
        public var session: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.Session?

        public init(expiresAfter: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter? = nil, session: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.Session? = nil) {
            self.expiresAfter = expiresAfter
            self.session = session
        }
    }
}

extension OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}

extension OpenAIContracts3.Realtime.ClientSecrets.Request.Create.Session {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("realtime") { return .realtimeSessionCreateRequestGa(try OpenAI.RealtimeSessionCreateRequestGA.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("transcription") {
                    return .realtimeTranscriptionSessionCreateRequestGa(try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeSessionCreateRequestGa(let value): try OpenAI.RealtimeSessionCreateRequestGA.coder.json(value)
                case .realtimeTranscriptionSessionCreateRequestGa(let value): try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.ClientSecrets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter.Anchor.createdAt)
        public let anchor: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter.Anchor
        public var seconds: Int64?

        public init(seconds: Int64? = nil) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(anchor: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter.Anchor, seconds: Int64?) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension OpenAIContracts3.Realtime.ClientSecrets.Request.Create {
    public enum Session: Hashable, Sendable, JSON.Coded {
        indirect case realtimeSessionCreateRequestGa(OpenAI.RealtimeSessionCreateRequestGA)
        indirect case realtimeTranscriptionSessionCreateRequestGa(OpenAI.RealtimeTranscriptionSessionCreateRequestGA)
        case other(JSON)
    }
}
