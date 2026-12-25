public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Safety {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(OpenAI.Failure) -> OpenAI.SafetyAlertResource
        }
    }
}

extension OpenAI.API.Safety.Alerts: HTTP.Interface {}

extension OpenAI.API.Safety.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/safety/alerts"
        \.id
    }
}

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Safety: Safety.Interface, Sendable {
        public protocol Interface {
            var casesValue: OpenAI.API.Safety.CasesValue { get }
            var alerts: OpenAI.API.Safety.Alerts { get }
        }
    }
}

extension OpenAI.API.Safety: HTTP.Interface {}
