public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization {
    public struct AdminApiKeys: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var adminApiKeys: OpenAI.Path.Organization.AdminApiKeys { .init(contract: contract) }
}

extension OpenAI.Path.Organization.AdminApiKeys {
    public func list(after: String? = nil, order: OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery.Order? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ApiKeyList {
        try await self.contract.organization.adminApiKeys.list(OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery(after: after, order: order, limit: limit))
    }

    public func create(name: String, expiresInSeconds: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.AdminApiKeyCreateResponse {
        try await self.contract.organization.adminApiKeys.create(OpenAIContracts1.Organization.AdminApiKeys.Request.Create(name: name, expiresInSeconds: expiresInSeconds))
    }
}
