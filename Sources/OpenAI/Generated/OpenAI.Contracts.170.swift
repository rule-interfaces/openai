public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Agents {
    public struct Environments: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Agents {
    public var environments: OpenAI.Path.Agents.Environments { .init(contract: contract) }
}

extension OpenAI.Path.Agents.Environments {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Environments.Request.ListQuery.Order? = nil,
        after: String? = nil,
        type: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.AgentEnvironmentListResource {
        try await self.contract.agents.environments.list(OpenAIContracts4.Agents.Environments.Request.ListQuery(limit: limit, order: order, after: after, type: type))
    }

    public func create(
        _ headers: OpenAIContracts4.Agents.Environments.Request.CreateHeaders,
        _ request: OpenAIContracts4.Agents.Environments.Request.Create
    ) async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource {
        try await self.contract.agents.environments.create(headers, request)
    }
}
