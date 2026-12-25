public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Organization.Projects.Health {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, alertId: String) async throws(OpenAI.Failure) -> OpenAI.HealthAlertResource
        }
    }
}

extension OpenAI.API.Organization.Projects.Health.Alerts: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.Health.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "health/alerts"
        \.alertId
    }
}
