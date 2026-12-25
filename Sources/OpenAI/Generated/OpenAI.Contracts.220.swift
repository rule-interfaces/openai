extension OpenAI.Path {
    public struct WebhookEndpoint: Sendable {
        let contract: OpenAI.API
        let webhookEndpointId: String
        public func get() async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointBody { try await self.contract.webhookEndpoints.get(webhookEndpointId: self.webhookEndpointId) }
        public func update(
            name: String? = nil,
            url: String? = nil,
            eventTypes: [OpenAI.API.WebhookEndpoints.Request.Update.EventTypes]? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointBody {
            try await self.contract.webhookEndpoints.update(webhookEndpointId: self.webhookEndpointId, OpenAI.API.WebhookEndpoints.Request.Update(name: name, url: url, eventTypes: eventTypes))
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedWebhookEndpointResource { try await self.contract.webhookEndpoints.delete(webhookEndpointId: self.webhookEndpointId) }
        public func rotateSecret(keepOldSecretActiveFor24Hours: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointWithSecretResource {
            try await self.contract.webhookEndpoints.rotateSecret(
                webhookEndpointId: self.webhookEndpointId,
                OpenAI.API.WebhookEndpoints.Request.RotateSecret(keepOldSecretActiveFor24Hours: keepOldSecretActiveFor24Hours)
            )
        }
        public func test(eventType: OpenAI.API.WebhookEndpoints.Request.Test.EventType) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointTestResultResource {
            try await self.contract.webhookEndpoints.test(webhookEndpointId: self.webhookEndpointId, OpenAI.API.WebhookEndpoints.Request.Test(eventType: eventType))
        }
    }
}
