import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct RateLimits: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var rateLimits: OpenAI.Path.Organization.Project.RateLimits { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.RateLimits {
    public func list(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectRateLimitListResponse {
        try await self.contract.organization.projects.rateLimits.list(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.RateLimits.Request.ListQuery(limit: limit, after: after, before: before)
        )
    }
}
