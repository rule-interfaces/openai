import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct ApiKeySettings: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var apiKeySettings: OpenAI.Path.Organization.ApiKeySettings { .init(contract: contract) }
}

extension OpenAI.Path.Organization.ApiKeySettings {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource { try await self.contract.organization.apiKeySettings.get() }

    public func update(creation: OpenAI.ApiKeyCreationSettingsInputParam) async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource {
        try await self.contract.organization.apiKeySettings.update(OpenAIContracts2.Organization.ApiKeySettings.Request.Update(creation: creation))
    }
}
