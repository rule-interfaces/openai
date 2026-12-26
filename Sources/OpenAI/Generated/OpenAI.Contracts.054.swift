public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Organization {
    public struct Costs: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var costs: OpenAI.Path.Organization.Costs { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Costs {
    public func get(
        startTime: Int64,
        endTime: Int64? = nil,
        projectIds: [String]? = nil,
        apiKeyIds: [String]? = nil,
        lineItems: [String]? = nil,
        groupBy: [OpenAIContracts1.Organization.Costs.Request.GetQuery.GroupBy]? = nil,
        modelFamilies: OpenAIContracts1.Organization.Costs.Request.GetQuery.ModelFamilies? = nil,
        apiSource: OpenAIContracts1.Organization.Costs.Request.GetQuery.ApiSource? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.PublicOrganizationCostsResource {
        try await self.contract.organization.costs.get(
            OpenAIContracts1.Organization.Costs.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                projectIds: projectIds,
                apiKeyIds: apiKeyIds,
                lineItems: lineItems,
                groupBy: groupBy,
                modelFamilies: modelFamilies,
                apiSource: apiSource,
                limit: limit,
                page: page
            )
        )
    }
}
