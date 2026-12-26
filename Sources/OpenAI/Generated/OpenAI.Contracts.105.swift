public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization.Project {
    public struct ModelPermissions: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var modelPermissions: OpenAI.Path.Organization.Project.ModelPermissions { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.ModelPermissions {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissions { try await self.contract.organization.projects.modelPermissions.get(projectId: self.projectId) }

    public func update(mode: OpenAIContracts1.Organization.Projects.ModelPermissions.Request.Update.Mode, modelIds: [String]) async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissions {
        try await self.contract.organization.projects.modelPermissions.update(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.ModelPermissions.Request.Update(mode: mode, modelIds: modelIds)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissionsDeleteResponse {
        try await self.contract.organization.projects.modelPermissions.delete(projectId: self.projectId)
    }
}
