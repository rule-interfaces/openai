public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Usage {
    public struct Decisions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Usage {
    public var decisions: OpenAI.Path.Organization.Usage.Decisions { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Usage.Decisions {
    public func get(
        startTime: Int64,
        endTime: Int64? = nil,
        bucketWidth: OpenAIContracts1.Organization.Usage.Decisions.Request.GetQuery.BucketWidth? = nil,
        limit: Int64? = nil,
        page: String? = nil,
        projectIds: [String]? = nil,
        groupBy: [OpenAIContracts1.Organization.Usage.Decisions.Request.GetQuery.GroupBy]? = nil,
        userIds: [String]? = nil,
        apiKeyIds: [String]? = nil,
        models: [String]? = nil,
        batch: Bool? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.PublicDecisionsUsageResponseResource {
        try await self.contract.organization.usage.decisions.get(
            OpenAIContracts1.Organization.Usage.Decisions.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                bucketWidth: bucketWidth,
                limit: limit,
                page: page,
                projectIds: projectIds,
                groupBy: groupBy,
                userIds: userIds,
                apiKeyIds: apiKeyIds,
                models: models,
                batch: batch
            )
        )
    }
}
