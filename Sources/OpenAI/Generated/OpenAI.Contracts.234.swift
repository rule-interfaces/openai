import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Project.Group {
    public struct Role: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let groupId: String
        package let roleId: String
    }
}

extension OpenAI.Path.Project.Group {
    public func role(_ roleId: String) -> OpenAI.Path.Project.Group.Role { .init(contract: contract, projectId: projectId, groupId: groupId, roleId: roleId) }
}

extension OpenAI.Path.Project.Group.Role {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails {
        try await self.contract.projects.groups.roles.get(projectId: self.projectId, groupId: self.groupId, roleId: self.roleId)
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource {
        try await self.contract.projects.groups.roles.delete(projectId: self.projectId, groupId: self.groupId, roleId: self.roleId)
    }
}
