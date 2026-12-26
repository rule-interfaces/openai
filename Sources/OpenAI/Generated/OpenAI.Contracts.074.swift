public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct ExternalKeys: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var externalKeys: OpenAI.Path.Organization.ExternalKeys { .init(contract: contract) }
}

extension OpenAI.Path.Organization.ExternalKeys {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts1.Organization.ExternalKeys.Request.ListQuery.Order? = nil,
        after: String? = nil,
        purpose: OpenAIContracts1.Organization.ExternalKeys.Request.ListQuery.Purpose? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListExternalKeysResource {
        try await self.contract.organization.externalKeys.list(OpenAIContracts1.Organization.ExternalKeys.Request.ListQuery(limit: limit, order: order, after: after, purpose: purpose))
    }

    public func create(_ request: OpenAI.V1OrganizationExternalKeysPostRequest) async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource {
        try await self.contract.organization.externalKeys.create(request)
    }
}
