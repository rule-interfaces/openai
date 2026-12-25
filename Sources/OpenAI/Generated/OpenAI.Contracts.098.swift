public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeyExpiryPolicy: ApiKeyExpiryPolicy.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeyExpiryPolicyResource
        }
    }
}

extension OpenAI.API.Organization.ApiKeyExpiryPolicy: HTTP.Interface {}

extension OpenAI.API.Organization.ApiKeyExpiryPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/api_key_expiry_policy"
    }
}

extension OpenAI.API.Organization.Health {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func get(alertId: String) async throws(OpenAI.Failure) -> OpenAI.HealthAlertResource
        }
    }
}

extension OpenAI.API.Organization.Health.Alerts: HTTP.Interface {}

extension OpenAI.API.Organization.Health.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/health/alerts"
        \.alertId
    }
}
