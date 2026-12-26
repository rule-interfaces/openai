public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebhookEventTypes: WebhookEventTypes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenAI.Failure) -> OpenAI.WebhookEventTypeListResource
        }
    }
}

extension OpenAIContracts4.WebhookEventTypes: HTTP.Interface {}

extension OpenAIContracts4.WebhookEventTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhook_event_types"
    }
}
