public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct WebhookEndpoints: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var webhookEndpoints: OpenAI.Path.WebhookEndpoints { .init(contract: contract) }
}

extension OpenAI.Path.WebhookEndpoints {
    public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointListResource {
        try await self.contract.webhookEndpoints.list(OpenAIContracts4.WebhookEndpoints.Request.ListQuery(limit: limit, after: after))
    }

    public func create(name: String, url: String, eventTypes: [OpenAIContracts4.WebhookEndpoints.Request.Create.EventTypes]) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointWithSecretResource {
        try await self.contract.webhookEndpoints.create(OpenAIContracts4.WebhookEndpoints.Request.Create(name: name, url: url, eventTypes: eventTypes))
    }
}
