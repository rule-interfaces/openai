import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization.Project {
    public struct RateLimit: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let rateLimitId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public func rateLimit(_ rateLimitId: String) -> OpenAI.Path.Organization.Project.RateLimit { .init(contract: contract, projectId: projectId, rateLimitId: rateLimitId) }
}

extension OpenAI.Path.Organization.Project.RateLimit {
    public func update(
        maxRequestsPer1Minute: Int64? = nil,
        maxTokensPer1Minute: Int64? = nil,
        maxImagesPer1Minute: Int64? = nil,
        maxAudioMegabytesPer1Minute: Int64? = nil,
        maxRequestsPer1Day: Int64? = nil,
        batch1DayMaxInputTokens: Int64? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectRateLimit {
        try await self.contract.organization.projects.rateLimits.update(
            projectId: self.projectId,
            rateLimitId: self.rateLimitId,
            OpenAIContracts1.Organization.Projects.RateLimits.Request.Update(
                maxRequestsPer1Minute: maxRequestsPer1Minute,
                maxTokensPer1Minute: maxTokensPer1Minute,
                maxImagesPer1Minute: maxImagesPer1Minute,
                maxAudioMegabytesPer1Minute: maxAudioMegabytesPer1Minute,
                maxRequestsPer1Day: maxRequestsPer1Day,
                batch1DayMaxInputTokens: batch1DayMaxInputTokens
            )
        )
    }
}
