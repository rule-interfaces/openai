public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Project.Group {
    public struct Roles: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let groupId: String
    }
}

extension OpenAI.Path.Project.Group {
    public var roles: OpenAI.Path.Project.Group.Roles { .init(contract: contract, projectId: projectId, groupId: groupId) }
}

extension OpenAI.Path.Project.Group.Roles {
    public func list(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery.Order? = nil) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
        try await self.contract.projects.groups.roles.list(
            projectId: self.projectId,
            groupId: self.groupId,
            OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery(limit: limit, after: after, order: order)
        )
    }

    public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.GroupRoleAssignment {
        try await self.contract.projects.groups.roles.create(projectId: self.projectId, groupId: self.groupId, OpenAIContracts3.Projects.Groups.Roles.Request.Create(roleId: roleId))
    }
}
