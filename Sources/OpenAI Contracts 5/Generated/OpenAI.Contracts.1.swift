public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Contracts_1
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organization: Organization.Interface, Sendable {
        public protocol Interface {
            var adminApiKeys: OpenAIContracts1.Organization.AdminApiKeys { get }
            var auditLogs: OpenAIContracts1.Organization.AuditLogs { get }
            var certificates: OpenAIContracts1.Organization.Certificates { get }
            var costs: OpenAIContracts1.Organization.Costs { get }
            var dataRetention: OpenAIContracts1.Organization.DataRetention { get }
            var groups: OpenAIContracts1.Organization.Groups { get }
            var invites: OpenAIContracts1.Organization.Invites { get }
            var projects: OpenAIContracts1.Organization.Projects { get }
            var roles: OpenAIContracts1.Organization.Roles { get }
            var spendAlerts: OpenAIContracts1.Organization.SpendAlerts { get }
            var usage: OpenAIContracts1.Organization.Usage { get }
            var users: OpenAIContracts1.Organization.Users { get }
            var externalKeys: OpenAIContracts1.Organization.ExternalKeys { get }
            var textWatermarking: OpenAIContracts2.Organization.TextWatermarking { get }
            var serviceTierSettings: OpenAIContracts2.Organization.ServiceTierSettings { get }
            var apiKeySettings: OpenAIContracts2.Organization.ApiKeySettings { get }
            var workloadIdentityProviders: OpenAIContracts2.Organization.WorkloadIdentityProviders { get }
            var externalStorage: OpenAIContracts2.Organization.ExternalStorage { get }
            var spendLimit: OpenAIContracts2.Organization.SpendLimit { get }
            var apiKeyExpiryPolicy: OpenAIContracts2.Organization.ApiKeyExpiryPolicy { get }
            var health: OpenAIContracts2.Organization.Health { get }
            var webhookEndpoints: OpenAIContracts2.Organization.WebhookEndpoints { get }
            var webhookEventTypes: OpenAIContracts2.Organization.WebhookEventTypes { get }
            func get() async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource
            func update(_ request: OpenAIContracts5.Organization.Request.Update) async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource
        }
    }
}

extension OpenAIContracts5.Organization: HTTP.Interface {}

extension OpenAIContracts5.Organization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization"
    }
}

extension OpenAIContracts5.Organization.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization"
        HTTP.Body.json(OpenAIContracts5.Organization.Request.Update.self)
    }
}

extension OpenAIContracts5.Organization {
    public enum Request {}
}

extension OpenAIContracts5.Organization.Request {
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

extension OpenAIContracts5.Organization {
    public typealias AdminApiKeys = OpenAIContracts1.Organization.AdminApiKeys
}

extension OpenAIContracts5.Organization {
    public typealias AuditLogs = OpenAIContracts1.Organization.AuditLogs
}

extension OpenAIContracts5.Organization {
    public typealias Certificates = OpenAIContracts1.Organization.Certificates
}

extension OpenAIContracts5.Organization {
    public typealias Costs = OpenAIContracts1.Organization.Costs
}

extension OpenAIContracts5.Organization {
    public typealias DataRetention = OpenAIContracts1.Organization.DataRetention
}

extension OpenAIContracts5.Organization {
    public typealias Groups = OpenAIContracts1.Organization.Groups
}

extension OpenAIContracts5.Organization {
    public typealias Invites = OpenAIContracts1.Organization.Invites
}

extension OpenAIContracts5.Organization {
    public typealias Projects = OpenAIContracts1.Organization.Projects
}

extension OpenAIContracts5.Organization {
    public typealias Roles = OpenAIContracts1.Organization.Roles
}

extension OpenAIContracts5.Organization {
    public typealias SpendAlerts = OpenAIContracts1.Organization.SpendAlerts
}

extension OpenAIContracts5.Organization {
    public typealias Usage = OpenAIContracts1.Organization.Usage
}

extension OpenAIContracts5.Organization {
    public typealias Users = OpenAIContracts1.Organization.Users
}

extension OpenAIContracts5.Organization {
    public typealias ExternalKeys = OpenAIContracts1.Organization.ExternalKeys
}

extension OpenAIContracts5.Organization {
    public typealias TextWatermarking = OpenAIContracts2.Organization.TextWatermarking
}

extension OpenAIContracts5.Organization {
    public typealias ServiceTierSettings = OpenAIContracts2.Organization.ServiceTierSettings
}

extension OpenAIContracts5.Organization {
    public typealias ApiKeySettings = OpenAIContracts2.Organization.ApiKeySettings
}

extension OpenAIContracts5.Organization {
    public typealias WorkloadIdentityProviders = OpenAIContracts2.Organization.WorkloadIdentityProviders
}

extension OpenAIContracts5.Organization {
    public typealias ExternalStorage = OpenAIContracts2.Organization.ExternalStorage
}

extension OpenAIContracts5.Organization {
    public typealias SpendLimit = OpenAIContracts2.Organization.SpendLimit
}

extension OpenAIContracts5.Organization {
    public typealias ApiKeyExpiryPolicy = OpenAIContracts2.Organization.ApiKeyExpiryPolicy
}

extension OpenAIContracts5.Organization {
    public typealias Health = OpenAIContracts2.Organization.Health
}

extension OpenAIContracts5.Organization {
    public typealias WebhookEndpoints = OpenAIContracts2.Organization.WebhookEndpoints
}

extension OpenAIContracts5.Organization {
    public typealias WebhookEventTypes = OpenAIContracts2.Organization.WebhookEventTypes
}
