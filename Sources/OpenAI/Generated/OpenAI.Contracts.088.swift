import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct WebhookEventTypes: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var webhookEventTypes: OpenAI.Path.Organization.WebhookEventTypes { .init(contract: contract) }
}

extension OpenAI.Path.Organization.WebhookEventTypes {
    public func list() async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEventTypeListResource { try await self.contract.organization.webhookEventTypes.list() }
}
