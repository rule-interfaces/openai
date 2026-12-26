public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts1.Organization.Projects.Health {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, alertId: String) async throws(OpenAI.Failure) -> OpenAI.HealthAlertResource
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Health.Alerts: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.Health.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "health/alerts"
        \.alertId
    }
}
