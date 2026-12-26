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
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts4.Chatkit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func cancel(sessionId: String) async throws(OpenAI.Failure) -> OpenAI.ChatSessionResource
            func create(_ request: OpenAIContracts4.Chatkit.Sessions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ChatSessionResource
        }
    }
}

extension OpenAIContracts4.Chatkit.Sessions: HTTP.Interface {}

extension OpenAIContracts4.Chatkit.Sessions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chatkit/sessions"
        \.sessionId
        "cancel"
    }
}

extension OpenAIContracts4.Chatkit.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chatkit/sessions"
        HTTP.Body.json(OpenAIContracts4.Chatkit.Sessions.Request.Create.self)
    }
}

extension OpenAIContracts4.Chatkit.Sessions {
    public enum Request {}
}

extension OpenAIContracts4.Chatkit.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var workflow: OpenAI.WorkflowParam
        public var user: String
        public var expiresAfter: OpenAI.ExpiresAfterParam?
        public var rateLimits: OpenAI.RateLimitsParam?
        public var chatkitConfiguration: OpenAI.ChatkitConfigurationParam?

        public init(
            workflow: OpenAI.WorkflowParam,
            user: String,
            expiresAfter: OpenAI.ExpiresAfterParam? = nil,
            rateLimits: OpenAI.RateLimitsParam? = nil,
            chatkitConfiguration: OpenAI.ChatkitConfigurationParam? = nil
        ) {
            self.workflow = workflow
            self.user = user
            self.expiresAfter = expiresAfter
            self.rateLimits = rateLimits
            self.chatkitConfiguration = chatkitConfiguration
        }
    }
}
