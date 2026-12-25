public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Realtime.Translations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Realtime.Translations.ClientSecrets.Request.Create) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranslationClientSecretCreateResponse
        }
    }
}

extension OpenAI.API.Realtime.Translations.ClientSecrets: HTTP.Interface {}

extension OpenAI.API.Realtime.Translations.ClientSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/translations/client_secrets"
        HTTP.Body.json(OpenAI.API.Realtime.Translations.ClientSecrets.Request.Create.self)
    }
}

extension OpenAI.API.Realtime.Translations.ClientSecrets {
    public enum Request {}
}

extension OpenAI.API.Realtime.Translations.ClientSecrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var session: OpenAI.RealtimeTranslationSessionCreateRequest
        public var expiresAfter: OpenAI.API.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter?

        public init(session: OpenAI.RealtimeTranslationSessionCreateRequest, expiresAfter: OpenAI.API.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter? = nil) {
            self.session = session
            self.expiresAfter = expiresAfter
        }
    }
}

extension OpenAI.API.Realtime.Translations.ClientSecrets.Request.Create {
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
