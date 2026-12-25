extension OpenAI.Path {
    public struct WebhookEventTypes: Sendable {
        let contract: OpenAI.API
        public func list() async throws(OpenAI.Failure) -> OpenAI.WebhookEventTypeListResource { try await self.contract.webhookEventTypes.list() }
    }
}
