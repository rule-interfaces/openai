public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization.Project {
    public struct ServiceTierSettings: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var serviceTierSettings: OpenAI.Path.Organization.Project.ServiceTierSettings { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.ServiceTierSettings {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectServiceTierSettingsResource { try await self.contract.organization.projects.serviceTierSettings.get(projectId: self.projectId) }

    public func update(
        default: OpenAIContracts1.Organization.Projects.ServiceTierSettings.Request.Update.Default? = nil,
        enabledTiers: OpenAIContracts1.Organization.Projects.ServiceTierSettings.Request.Update.EnabledTiers? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceTierSettingsResource {
        try await self.contract.organization.projects.serviceTierSettings.update(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.ServiceTierSettings.Request.Update(default: `default`, enabledTiers: enabledTiers)
        )
    }
}
