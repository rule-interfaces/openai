public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct Agents: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var agents: OpenAI.Path.Agents { .init(contract: contract) }
}

extension OpenAI.Path.Agents {
    public func list(limit: Int64? = nil, order: OpenAIContracts4.Agents.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.AgentListResource {
        try await self.contract.agents.list(OpenAIContracts4.Agents.Request.ListQuery(limit: limit, order: order, after: after))
    }

    public func create(
        model: String,
        defaultEnvironment: OpenAI.AgentEnvironmentParam? = nil,
        experimental: OpenAI.ExperimentalConfigParam? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        reasoning: OpenAI.ReasoningParam? = nil,
        text: OpenAI.TextParam? = nil,
        serviceTier: OpenAIContracts4.Agents.Request.Create.ServiceTier? = nil,
        instructions: String? = nil,
        tools: [OpenAI.PersistedAgentToolConfigParam]? = nil,
        multiAgent: OpenAI.MultiAgentConfigCurrentParam? = nil,
        compaction: OpenAI.CompactionParam? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.AgentResource {
        try await self.contract.agents.create(
            OpenAIContracts4.Agents.Request.Create(
                model: model,
                defaultEnvironment: defaultEnvironment,
                experimental: experimental,
                metadata: metadata,
                name: name,
                reasoning: reasoning,
                text: text,
                serviceTier: serviceTier,
                instructions: instructions,
                tools: tools,
                multiAgent: multiAgent,
                compaction: compaction
            )
        )
    }
}
