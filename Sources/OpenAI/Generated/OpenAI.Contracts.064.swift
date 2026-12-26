public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Usage {
    public struct CodeInterpreterSessions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Usage {
    public var codeInterpreterSessions: OpenAI.Path.Organization.Usage.CodeInterpreterSessions { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Usage.CodeInterpreterSessions {
    public func get(
        startTime: Int64,
        endTime: Int64? = nil,
        bucketWidth: OpenAIContracts1.Organization.Usage.CodeInterpreterSessions.Request.GetQuery.BucketWidth? = nil,
        projectIds: [String]? = nil,
        groupBy: [String]? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
        try await self.contract.organization.usage.codeInterpreterSessions.get(
            OpenAIContracts1.Organization.Usage.CodeInterpreterSessions.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                bucketWidth: bucketWidth,
                projectIds: projectIds,
                groupBy: groupBy,
                limit: limit,
                page: page
            )
        )
    }
}
