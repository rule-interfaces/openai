public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Usage {
    public struct FileSearchCalls: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Usage {
    public var fileSearchCalls: OpenAI.Path.Organization.Usage.FileSearchCalls { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Usage.FileSearchCalls {
    public func get(
        startTime: Int64,
        endTime: Int64? = nil,
        bucketWidth: OpenAIContracts1.Organization.Usage.FileSearchCalls.Request.GetQuery.BucketWidth? = nil,
        projectIds: [String]? = nil,
        userIds: [String]? = nil,
        apiKeyIds: [String]? = nil,
        vectorStoreIds: [String]? = nil,
        groupBy: [OpenAIContracts1.Organization.Usage.FileSearchCalls.Request.GetQuery.GroupBy]? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
        try await self.contract.organization.usage.fileSearchCalls.get(
            OpenAIContracts1.Organization.Usage.FileSearchCalls.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                bucketWidth: bucketWidth,
                projectIds: projectIds,
                userIds: userIds,
                apiKeyIds: apiKeyIds,
                vectorStoreIds: vectorStoreIds,
                groupBy: groupBy,
                limit: limit,
                page: page
            )
        )
    }
}
