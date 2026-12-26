public import HTTP
public import HTTP_Router_Reply
public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct Projects: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var projects: OpenAI.Path.Organization.Projects { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Projects {
    public func list(limit: Int64? = nil, after: String? = nil, includeArchived: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectListResponse {
        try await self.contract.organization.projects.list(OpenAIContracts1.Organization.Projects.Request.ListQuery(limit: limit, after: after, includeArchived: includeArchived))
    }

    public func create(
        name: String,
        geography: String? = nil,
        residency: OpenAIContracts1.Organization.Projects.Request.Create.Residency? = nil,
        externalKeyId: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Project {
        try await self.contract.organization.projects.create(
            OpenAIContracts1.Organization.Projects.Request.Create(name: name, geography: geography, residency: residency, externalKeyId: externalKeyId)
        ).body
    }

    public func createReply(
        name: String,
        geography: String? = nil,
        residency: OpenAIContracts1.Organization.Projects.Request.Create.Residency? = nil,
        externalKeyId: String? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.Project> {
        try await self.contract.organization.projects.create(
            OpenAIContracts1.Organization.Projects.Request.Create(name: name, geography: geography, residency: residency, externalKeyId: externalKeyId)
        )
    }
}
