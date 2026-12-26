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
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts3.Realtime.Translations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranslationClientSecretCreateResponse
        }
    }
}

extension OpenAIContracts3.Realtime.Translations.ClientSecrets: HTTP.Interface {}

extension OpenAIContracts3.Realtime.Translations.ClientSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/translations/client_secrets"
        HTTP.Body.json(OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.self)
    }
}

extension OpenAIContracts3.Realtime.Translations.ClientSecrets {
    public enum Request {}
}

extension OpenAIContracts3.Realtime.Translations.ClientSecrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var session: OpenAI.RealtimeTranslationSessionCreateRequest
        public var expiresAfter: OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter?

        public init(session: OpenAI.RealtimeTranslationSessionCreateRequest, expiresAfter: OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter? = nil) {
            self.session = session
            self.expiresAfter = expiresAfter
        }
    }
}

extension OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}

extension OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter.Anchor.createdAt)
        public let anchor: OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter.Anchor
        public var seconds: Int64?

        public init(seconds: Int64? = nil) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(anchor: OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter.Anchor, seconds: Int64?) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}
