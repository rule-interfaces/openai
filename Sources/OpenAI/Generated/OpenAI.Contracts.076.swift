public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct ServiceTierSettings: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var serviceTierSettings: OpenAI.Path.Organization.ServiceTierSettings { .init(contract: contract) }
}

extension OpenAI.Path.Organization.ServiceTierSettings {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource { try await self.contract.organization.serviceTierSettings.get() }

    public func update(enabledTiers: OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers) async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource {
        try await self.contract.organization.serviceTierSettings.update(OpenAIContracts2.Organization.ServiceTierSettings.Request.Update(enabledTiers: enabledTiers))
    }
}
