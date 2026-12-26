import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct HostedToolPermissions: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var hostedToolPermissions: OpenAI.Path.Organization.Project.HostedToolPermissions { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.HostedToolPermissions {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectHostedToolPermissions { try await self.contract.organization.projects.hostedToolPermissions.get(projectId: self.projectId) }

    public func update(
        fileSearch: OpenAI.HostedToolPermissionUpdate? = nil,
        webSearch: OpenAI.HostedToolPermissionUpdate? = nil,
        imageGeneration: OpenAI.HostedToolPermissionUpdate? = nil,
        mcp: OpenAI.HostedToolPermissionUpdate? = nil,
        codeInterpreter: OpenAI.HostedToolPermissionUpdate? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectHostedToolPermissions {
        try await self.contract.organization.projects.hostedToolPermissions.update(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.HostedToolPermissions.Request.Update(
                fileSearch: fileSearch,
                webSearch: webSearch,
                imageGeneration: imageGeneration,
                mcp: mcp,
                codeInterpreter: codeInterpreter
            )
        )
    }
}
