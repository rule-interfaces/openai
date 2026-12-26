import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Project {
    public struct Role: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let roleId: String
    }
}

extension OpenAI.Path.Project {
    public func role(_ roleId: String) -> OpenAI.Path.Project.Role { .init(contract: contract, projectId: projectId, roleId: roleId) }
}

extension OpenAI.Path.Project.Role {
    public func get() async throws(OpenAI.Failure) -> OpenAI.Role { try await self.contract.projects.roles.get(projectId: self.projectId, roleId: self.roleId) }

    public func update(permissions: [String]? = nil, description: String? = nil, roleName: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
        try await self.contract.projects.roles.update(
            projectId: self.projectId,
            roleId: self.roleId,
            OpenAIContracts3.Projects.Roles.Request.Update(permissions: permissions, description: description, roleName: roleName)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.RoleDeletedResource { try await self.contract.projects.roles.delete(projectId: self.projectId, roleId: self.roleId) }
}
