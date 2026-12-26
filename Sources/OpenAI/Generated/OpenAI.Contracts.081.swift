import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct ApiKeyExpiryPolicy: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var apiKeyExpiryPolicy: OpenAI.Path.Organization.ApiKeyExpiryPolicy { .init(contract: contract) }
}

extension OpenAI.Path.Organization.ApiKeyExpiryPolicy {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeyExpiryPolicyResource { try await self.contract.organization.apiKeyExpiryPolicy.get() }
}
