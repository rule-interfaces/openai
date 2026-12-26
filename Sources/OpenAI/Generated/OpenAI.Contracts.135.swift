import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct WebhookEndpoint: Sendable {
        package let contract: OpenAIContracts.API
        package let webhookEndpointId: String
    }
}

extension OpenAI.Path.Organization {
    public func webhookEndpoint(_ webhookEndpointId: String) -> OpenAI.Path.Organization.WebhookEndpoint { .init(contract: contract, webhookEndpointId: webhookEndpointId) }
}

extension OpenAI.Path.Organization.WebhookEndpoint {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointBody { try await self.contract.organization.webhookEndpoints.get(webhookEndpointId: self.webhookEndpointId) }

    public func update(name: String? = nil, url: String? = nil, eventTypes: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointBody {
        try await self.contract.organization.webhookEndpoints.update(
            webhookEndpointId: self.webhookEndpointId,
            OpenAIContracts2.Organization.WebhookEndpoints.Request.Update(name: name, url: url, eventTypes: eventTypes)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationDeletedWebhookEndpointResource {
        try await self.contract.organization.webhookEndpoints.delete(webhookEndpointId: self.webhookEndpointId)
    }

    public func rotateSecret(keepOldSecretActiveFor24Hours: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointWithSecretResource {
        try await self.contract.organization.webhookEndpoints.rotateSecret(
            webhookEndpointId: self.webhookEndpointId,
            OpenAIContracts2.Organization.WebhookEndpoints.Request.RotateSecret(keepOldSecretActiveFor24Hours: keepOldSecretActiveFor24Hours)
        )
    }

    public func test(eventType: String) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointTestResultResource {
        try await self.contract.organization.webhookEndpoints.test(webhookEndpointId: self.webhookEndpointId, OpenAIContracts2.Organization.WebhookEndpoints.Request.Test(eventType: eventType))
    }
}
