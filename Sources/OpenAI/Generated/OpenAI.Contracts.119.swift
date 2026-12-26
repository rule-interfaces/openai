import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct ApiKey: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let apiKeyId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public func apiKey(_ apiKeyId: String) -> OpenAI.Path.Organization.Project.ApiKey { .init(contract: contract, projectId: projectId, apiKeyId: apiKeyId) }
}

extension OpenAI.Path.Organization.Project.ApiKey {
    public func get(includeDisabled: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey {
        try await self.contract.organization.projects.apiKeys.get(
            projectId: self.projectId,
            apiKeyId: self.apiKeyId,
            OpenAIContracts1.Organization.Projects.ApiKeys.Request.GetQuery(includeDisabled: includeDisabled)
        )
    }

    public func update(spendLimit: OpenAI.UpdateProjectKeySpendLimitParams? = nil, expiresInSeconds: Int64? = nil, scopes: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey {
        try await self.contract.organization.projects.apiKeys.update(
            projectId: self.projectId,
            apiKeyId: self.apiKeyId,
            OpenAIContracts1.Organization.Projects.ApiKeys.Request.Update(spendLimit: spendLimit, expiresInSeconds: expiresInSeconds, scopes: scopes)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyDeleteResponse {
        try await self.contract.organization.projects.apiKeys.delete(projectId: self.projectId, apiKeyId: self.apiKeyId)
    }
}
