public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Project.User {
    public struct Roles: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let userId: String
    }
}

extension OpenAI.Path.Project.User {
    public var roles: OpenAI.Path.Project.User.Roles { .init(contract: contract, projectId: projectId, userId: userId) }
}

extension OpenAI.Path.Project.User.Roles {
    public func list(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts3.Projects.Users.Roles.Request.ListQuery.Order? = nil) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
        try await self.contract.projects.users.roles.list(
            projectId: self.projectId,
            userId: self.userId,
            OpenAIContracts3.Projects.Users.Roles.Request.ListQuery(limit: limit, after: after, order: order)
        )
    }

    public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.UserRoleAssignment {
        try await self.contract.projects.users.roles.create(projectId: self.projectId, userId: self.userId, OpenAIContracts3.Projects.Users.Roles.Request.Create(roleId: roleId))
    }
}
