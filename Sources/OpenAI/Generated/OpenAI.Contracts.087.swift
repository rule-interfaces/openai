public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path.Organization {
    public struct WebhookEndpoints: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var webhookEndpoints: OpenAI.Path.Organization.WebhookEndpoints { .init(contract: contract) }
}

extension OpenAI.Path.Organization.WebhookEndpoints {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts2.Organization.WebhookEndpoints.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointListResource {
        try await self.contract.organization.webhookEndpoints.list(OpenAIContracts2.Organization.WebhookEndpoints.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(name: String, url: String, eventTypes: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointWithSecretResource {
        try await self.contract.organization.webhookEndpoints.create(OpenAIContracts2.Organization.WebhookEndpoints.Request.Create(name: name, url: url, eventTypes: eventTypes))
    }
}
