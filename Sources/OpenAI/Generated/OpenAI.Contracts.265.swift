public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct WebhookEndpoint: Sendable {
        package let contract: OpenAIContracts.API
        package let webhookEndpointId: String
    }
}

extension OpenAI.Path {
    public func webhookEndpoint(_ webhookEndpointId: String) -> OpenAI.Path.WebhookEndpoint { .init(contract: contract, webhookEndpointId: webhookEndpointId) }
}

extension OpenAI.Path.WebhookEndpoint {
    public func get() async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointBody { try await self.contract.webhookEndpoints.get(webhookEndpointId: self.webhookEndpointId) }

    public func update(
        name: String? = nil,
        url: String? = nil,
        eventTypes: [OpenAIContracts4.WebhookEndpoints.Request.Update.EventTypes]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointBody {
        try await self.contract.webhookEndpoints.update(webhookEndpointId: self.webhookEndpointId, OpenAIContracts4.WebhookEndpoints.Request.Update(name: name, url: url, eventTypes: eventTypes))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedWebhookEndpointResource { try await self.contract.webhookEndpoints.delete(webhookEndpointId: self.webhookEndpointId) }

    public func rotateSecret(keepOldSecretActiveFor24Hours: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointWithSecretResource {
        try await self.contract.webhookEndpoints.rotateSecret(
            webhookEndpointId: self.webhookEndpointId,
            OpenAIContracts4.WebhookEndpoints.Request.RotateSecret(keepOldSecretActiveFor24Hours: keepOldSecretActiveFor24Hours)
        )
    }

    public func test(eventType: OpenAIContracts4.WebhookEndpoints.Request.Test.EventType) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointTestResultResource {
        try await self.contract.webhookEndpoints.test(webhookEndpointId: self.webhookEndpointId, OpenAIContracts4.WebhookEndpoints.Request.Test(eventType: eventType))
    }
}
