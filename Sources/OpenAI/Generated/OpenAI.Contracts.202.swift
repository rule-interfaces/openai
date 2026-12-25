extension OpenAI.Path {
    public struct WebhookEndpoints: Sendable {
        let contract: OpenAI.API
        public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointListResource {
            try await self.contract.webhookEndpoints.list(OpenAI.API.WebhookEndpoints.Request.ListQuery(limit: limit, after: after))
        }
        public func create(name: String, url: String, eventTypes: [OpenAI.API.WebhookEndpoints.Request.Create.EventTypes]) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointWithSecretResource {
            try await self.contract.webhookEndpoints.create(OpenAI.API.WebhookEndpoints.Request.Create(name: name, url: url, eventTypes: eventTypes))
        }
    }
}
