public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct Groups: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var groups: OpenAI.Path.Organization.Project.Groups { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.Groups {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectGroupListResource {
        try await self.contract.organization.projects.groups.list(projectId: self.projectId, OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(groupId: String, role: String) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup {
        try await self.contract.organization.projects.groups.create(projectId: self.projectId, OpenAIContracts1.Organization.Projects.Groups.Request.Create(groupId: groupId, role: role))
    }
}
