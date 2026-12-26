import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct WebhookEventTypes: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var webhookEventTypes: OpenAI.Path.WebhookEventTypes { .init(contract: contract) }
}

extension OpenAI.Path.WebhookEventTypes {
    public func list() async throws(OpenAI.Failure) -> OpenAI.WebhookEventTypeListResource { try await self.contract.webhookEventTypes.list() }
}
