public import HTTP
public import HTTP_Router_Reply
import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct Users: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var users: OpenAI.Path.Organization.Project.Users { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.Users {
    public func get(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectUserListResponse {
        try await self.contract.organization.projects.users.get(projectId: self.projectId, OpenAIContracts1.Organization.Projects.Users.Request.GetProjectIdQueryQuery(limit: limit, after: after))
    }

    public func create(role: String, userId: String? = nil, email: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectUser {
        try await self.contract.organization.projects.users.create(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.Users.Request.Create(role: role, userId: userId, email: email)
        ).body
    }

    public func createReply(role: String, userId: String? = nil, email: String? = nil) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.ProjectUser> {
        try await self.contract.organization.projects.users.create(projectId: self.projectId, OpenAIContracts1.Organization.Projects.Users.Request.Create(role: role, userId: userId, email: email))
    }
}
