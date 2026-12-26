public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Usage {
    public struct Completions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Usage {
    public var completions: OpenAI.Path.Organization.Usage.Completions { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Usage.Completions {
    public func get(
        startTime: Int64,
        endTime: Int64? = nil,
        bucketWidth: OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.BucketWidth? = nil,
        projectIds: [String]? = nil,
        userIds: [String]? = nil,
        apiKeyIds: [String]? = nil,
        models: [String]? = nil,
        batch: Bool? = nil,
        apiSource: OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.ApiSource? = nil,
        groupBy: [OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.GroupBy]? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
        try await self.contract.organization.usage.completions.get(
            OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                bucketWidth: bucketWidth,
                projectIds: projectIds,
                userIds: userIds,
                apiKeyIds: apiKeyIds,
                models: models,
                batch: batch,
                apiSource: apiSource,
                groupBy: groupBy,
                limit: limit,
                page: page
            )
        )
    }
}
