public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct Models: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var models: OpenAI.Path.Models { .init(contract: contract) }
}

extension OpenAI.Path.Models {
    public func list(limit: Int64? = nil, order: OpenAIContracts3.Models.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ListModelsResponse {
        try await self.contract.models.list(OpenAIContracts3.Models.Request.ListQuery(limit: limit, order: order, after: after))
    }
}
