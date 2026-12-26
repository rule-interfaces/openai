public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts4.Safety {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(OpenAI.Failure) -> OpenAI.SafetyAlertResource
        }
    }
}

extension OpenAIContracts4.Safety.Alerts: HTTP.Interface {}

extension OpenAIContracts4.Safety.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/safety/alerts"
        \.id
    }
}
