public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization.Project {
    public struct Group: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let groupId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public func group(_ groupId: String) -> OpenAI.Path.Organization.Project.Group { .init(contract: contract, projectId: projectId, groupId: groupId) }
}

extension OpenAI.Path.Organization.Project.Group {
    public func get(groupType: OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery.GroupType? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup {
        try await self.contract.organization.projects.groups.get(projectId: self.projectId, groupId: self.groupId, OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery(groupType: groupType))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectGroupDeletedResource {
        try await self.contract.organization.projects.groups.delete(projectId: self.projectId, groupId: self.groupId)
    }
}
