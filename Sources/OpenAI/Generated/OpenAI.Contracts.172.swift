import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Agents.Environments {
    public struct EnvironmentTemplate: Sendable {
        package let contract: OpenAIContracts.API
        package let environmentTemplateId: String
    }
}

extension OpenAI.Path.Agents.Environments {
    public func environmentTemplate(_ environmentTemplateId: String) -> OpenAI.Path.Agents.Environments.EnvironmentTemplate { .init(contract: contract, environmentTemplateId: environmentTemplateId) }
}

extension OpenAI.Path.Agents.Environments.EnvironmentTemplate {
    public func get() async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource {
        try await self.contract.agents.environments.templates.get(environmentTemplateId: self.environmentTemplateId)
    }

    public func update(
        name: String? = nil,
        packages: OpenAI.EnvironmentPackagesParam? = nil,
        setupCommands: [OpenAI.SetupCommandParam]? = nil,
        network: OpenAI.NetworkPolicyParam? = nil,
        desktop: OpenAI.DesktopParam? = nil,
        env: [String: String]? = nil,
        capabilityDirectories: [String]? = nil,
        skills: [OpenAI.HostedSkillParam]? = nil,
        plugins: [OpenAI.HostedPluginParamInline]? = nil,
        files: [OpenAI.HostedEnvironmentFileParam]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource {
        try await self.contract.agents.environments.templates.update(
            environmentTemplateId: self.environmentTemplateId,
            OpenAIContracts4.Agents.Environments.Templates.Request.Update(
                name: name,
                packages: packages,
                setupCommands: setupCommands,
                network: network,
                desktop: desktop,
                env: env,
                capabilityDirectories: capabilityDirectories,
                skills: skills,
                plugins: plugins,
                files: files
            )
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedEnvironmentTemplateResource {
        try await self.contract.agents.environments.templates.delete(environmentTemplateId: self.environmentTemplateId)
    }
}
