public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Usage {
    public struct Images: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Usage {
    public var images: OpenAI.Path.Organization.Usage.Images { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Usage.Images {
    public func get(
        startTime: Int64,
        endTime: Int64? = nil,
        bucketWidth: OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.BucketWidth? = nil,
        sources: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sources]? = nil,
        sizes: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sizes]? = nil,
        projectIds: [String]? = nil,
        userIds: [String]? = nil,
        apiKeyIds: [String]? = nil,
        models: [String]? = nil,
        groupBy: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.GroupBy]? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
        try await self.contract.organization.usage.images.get(
            OpenAIContracts1.Organization.Usage.Images.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                bucketWidth: bucketWidth,
                sources: sources,
                sizes: sizes,
                projectIds: projectIds,
                userIds: userIds,
                apiKeyIds: apiKeyIds,
                models: models,
                groupBy: groupBy,
                limit: limit,
                page: page
            )
        )
    }
}
