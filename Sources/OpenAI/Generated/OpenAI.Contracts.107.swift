public import HTTP
public import HTTP_Router_Reply
import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Project {
    public struct ServiceAccounts: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var serviceAccounts: OpenAI.Path.Organization.Project.ServiceAccounts { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.ServiceAccounts {
    public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountListResponse {
        try await self.contract.organization.projects.serviceAccounts.list(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.ListQuery(limit: limit, after: after)
        )
    }

    public func create(
        name: String,
        spendLimit: OpenAI.CreateSpendLimitParams? = nil,
        createServiceAccountOnly: Bool? = nil,
        expiresInSeconds: Int64? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountCreateResponse {
        try await self.contract.organization.projects.serviceAccounts.create(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Create(
                name: name,
                spendLimit: spendLimit,
                createServiceAccountOnly: createServiceAccountOnly,
                expiresInSeconds: expiresInSeconds
            )
        ).body
    }

    public func createReply(
        name: String,
        spendLimit: OpenAI.CreateSpendLimitParams? = nil,
        createServiceAccountOnly: Bool? = nil,
        expiresInSeconds: Int64? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.ProjectServiceAccountCreateResponse> {
        try await self.contract.organization.projects.serviceAccounts.create(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Create(
                name: name,
                spendLimit: spendLimit,
                createServiceAccountOnly: createServiceAccountOnly,
                expiresInSeconds: expiresInSeconds
            )
        )
    }
}
