public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Agents.Environments {
    public struct Templates: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Agents.Environments {
    public var templates: OpenAI.Path.Agents.Environments.Templates { .init(contract: contract) }
}

extension OpenAI.Path.Agents.Environments.Templates {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Environments.Templates.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateListResource {
        try await self.contract.agents.environments.templates.list(OpenAIContracts4.Agents.Environments.Templates.Request.ListQuery(limit: limit, order: order, after: after))
    }

    public func create(
        packages: OpenAI.EnvironmentPackagesParam? = nil,
        setupCommands: [OpenAI.SetupCommandParam]? = nil,
        network: OpenAI.NetworkPolicyParam? = nil,
        desktop: OpenAI.DesktopParam? = nil,
        env: [String: String]? = nil,
        capabilityDirectories: [String]? = nil,
        skills: [OpenAI.HostedSkillParam]? = nil,
        plugins: [OpenAI.HostedPluginParamInline]? = nil,
        files: [OpenAI.HostedEnvironmentFileParam]? = nil,
        name: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource {
        try await self.contract.agents.environments.templates.create(
            OpenAIContracts4.Agents.Environments.Templates.Request.Create(
                packages: packages,
                setupCommands: setupCommands,
                network: network,
                desktop: desktop,
                env: env,
                capabilityDirectories: capabilityDirectories,
                skills: skills,
                plugins: plugins,
                files: files,
                name: name
            )
        )
    }
}
