import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct ApiKeyExpiryPolicy: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var apiKeyExpiryPolicy: OpenAI.Path.Organization.Project.ApiKeyExpiryPolicy { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.ApiKeyExpiryPolicy {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyExpiryPolicyResource { try await self.contract.organization.projects.apiKeyExpiryPolicy.get(projectId: self.projectId) }
}
