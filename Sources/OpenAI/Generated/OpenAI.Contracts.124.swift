import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization.Project {
    public struct User: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let userId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public func user(_ userId: String) -> OpenAI.Path.Organization.Project.User { .init(contract: contract, projectId: projectId, userId: userId) }
}

extension OpenAI.Path.Organization.Project.User {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectUser { try await self.contract.organization.projects.users.get(projectId: self.projectId, userId: self.userId) }

    public func update(role: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectUser {
        try await self.contract.organization.projects.users.update(projectId: self.projectId, userId: self.userId, OpenAIContracts1.Organization.Projects.Users.Request.Update(role: role))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectUserDeleteResponse {
        try await self.contract.organization.projects.users.delete(projectId: self.projectId, userId: self.userId)
    }
}
