public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organization: Organization.Interface, Sendable {
        public protocol Interface {
            var adminApiKeys: OpenAI.API.Organization.AdminApiKeys { get }
            var auditLogs: OpenAI.API.Organization.AuditLogs { get }
            var certificates: OpenAI.API.Organization.Certificates { get }
            var costs: OpenAI.API.Organization.Costs { get }
            var dataRetention: OpenAI.API.Organization.DataRetention { get }
            var groups: OpenAI.API.Organization.Groups { get }
            var invites: OpenAI.API.Organization.Invites { get }
            var projects: OpenAI.API.Organization.Projects { get }
            var roles: OpenAI.API.Organization.Roles { get }
            var spendAlerts: OpenAI.API.Organization.SpendAlerts { get }
            var usage: OpenAI.API.Organization.Usage { get }
            var users: OpenAI.API.Organization.Users { get }
            var externalKeys: OpenAI.API.Organization.ExternalKeys { get }
            var textWatermarking: OpenAI.API.Organization.TextWatermarking { get }
            var serviceTierSettings: OpenAI.API.Organization.ServiceTierSettings { get }
            var apiKeySettings: OpenAI.API.Organization.ApiKeySettings { get }
            var workloadIdentityProviders: OpenAI.API.Organization.WorkloadIdentityProviders { get }
            var externalStorage: OpenAI.API.Organization.ExternalStorage { get }
            var spendLimit: OpenAI.API.Organization.SpendLimit { get }
            var apiKeyExpiryPolicy: OpenAI.API.Organization.ApiKeyExpiryPolicy { get }
            var health: OpenAI.API.Organization.Health { get }
            var webhookEndpoints: OpenAI.API.Organization.WebhookEndpoints { get }
            var webhookEventTypes: OpenAI.API.Organization.WebhookEventTypes { get }
            func get() async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource
            func update(_ request: OpenAI.API.Organization.Request.Update) async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource
        }
    }
}

extension OpenAI.API.Organization: HTTP.Interface {}

extension OpenAI.API.Organization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization"
    }
}

extension OpenAI.API.Organization.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization"
        HTTP.Body.json(OpenAI.API.Organization.Request.Update.self)
    }
}

extension OpenAI.API.Organization {
    public enum Request {}
}

extension OpenAI.API.Organization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
        }
    }
}
