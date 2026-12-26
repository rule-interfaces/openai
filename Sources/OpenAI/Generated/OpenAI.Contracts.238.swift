import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Project.User {
    public struct Role: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let userId: String
        package let roleId: String
    }
}

extension OpenAI.Path.Project.User {
    public func role(_ roleId: String) -> OpenAI.Path.Project.User.Role { .init(contract: contract, projectId: projectId, userId: userId, roleId: roleId) }
}

extension OpenAI.Path.Project.User.Role {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails {
        try await self.contract.projects.users.roles.get(projectId: self.projectId, userId: self.userId, roleId: self.roleId)
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource {
        try await self.contract.projects.users.roles.delete(projectId: self.projectId, userId: self.userId, roleId: self.roleId)
    }
}
