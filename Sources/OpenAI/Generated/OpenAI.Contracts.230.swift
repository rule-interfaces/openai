public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Project {
    public struct Roles: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Project {
    public var roles: OpenAI.Path.Project.Roles { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Project.Roles {
    public func list(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts3.Projects.Roles.Request.ListQuery.Order? = nil) async throws(OpenAI.Failure) -> OpenAI.PublicRoleListResource {
        try await self.contract.projects.roles.list(projectId: self.projectId, OpenAIContracts3.Projects.Roles.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(roleName: String, permissions: [String], description: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
        try await self.contract.projects.roles.create(projectId: self.projectId, OpenAIContracts3.Projects.Roles.Request.Create(roleName: roleName, permissions: permissions, description: description))
    }
}
