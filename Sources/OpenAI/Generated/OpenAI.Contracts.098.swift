public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Project {
    public struct ApiKeys: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var apiKeys: OpenAI.Path.Organization.Project.ApiKeys { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.ApiKeys {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        ownerProjectAccess: OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.OwnerProjectAccess? = nil,
        status: OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.Status? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyListResponse {
        try await self.contract.organization.projects.apiKeys.list(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery(limit: limit, after: after, ownerProjectAccess: ownerProjectAccess, status: status)
        )
    }
}
