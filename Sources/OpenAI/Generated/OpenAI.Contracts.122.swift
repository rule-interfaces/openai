public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Project {
    public struct ServiceAccount: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let serviceAccountId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public func serviceAccount(_ serviceAccountId: String) -> OpenAI.Path.Organization.Project.ServiceAccount { .init(contract: contract, projectId: projectId, serviceAccountId: serviceAccountId) }
}

extension OpenAI.Path.Organization.Project.ServiceAccount {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccount {
        try await self.contract.organization.projects.serviceAccounts.get(projectId: self.projectId, serviceAccountId: self.serviceAccountId)
    }

    public func update(name: String? = nil, role: OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update.Role? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccount {
        try await self.contract.organization.projects.serviceAccounts.update(
            projectId: self.projectId,
            serviceAccountId: self.serviceAccountId,
            OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update(name: name, role: role)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountDeleteResponse {
        try await self.contract.organization.projects.serviceAccounts.delete(projectId: self.projectId, serviceAccountId: self.serviceAccountId)
    }

    public func apiKeys(
        name: String? = nil,
        scopes: [String]? = nil,
        expiresInSeconds: Int64? = nil,
        spendLimit: OpenAI.CreateSpendLimitParams? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ServiceAccountApiKeyBody {
        try await self.contract.organization.projects.serviceAccounts.apiKeys(
            projectId: self.projectId,
            serviceAccountId: self.serviceAccountId,
            OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.ApiKeys(name: name, scopes: scopes, expiresInSeconds: expiresInSeconds, spendLimit: spendLimit)
        )
    }
}
