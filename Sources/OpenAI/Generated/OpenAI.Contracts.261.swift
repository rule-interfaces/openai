public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct Agent: Sendable {
        package let contract: OpenAIContracts.API
        package let agentId: String
    }
}

extension OpenAI.Path {
    public func agent(_ agentId: String) -> OpenAI.Path.Agent { .init(contract: contract, agentId: agentId) }
}

extension OpenAI.Path.Agent {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AgentResource { try await self.contract.agents.get(agentId: self.agentId) }

    public func update(
        experimental: OpenAI.ExperimentalConfigOverridesParam? = nil,
        model: String? = nil,
        reasoning: OpenAI.ReasoningParam? = nil,
        text: OpenAI.TextParam? = nil,
        serviceTier: OpenAIContracts4.Agents.Request.Update.ServiceTier? = nil,
        instructions: String? = nil,
        multiAgent: OpenAI.MultiAgentConfigCurrentParam? = nil,
        compaction: OpenAI.CompactionParam? = nil,
        defaultEnvironment: OpenAI.AgentEnvironmentParam? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        tools: [OpenAI.PersistedAgentToolConfigParam]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.AgentResource {
        try await self.contract.agents.update(
            agentId: self.agentId,
            OpenAIContracts4.Agents.Request.Update(
                experimental: experimental,
                model: model,
                reasoning: reasoning,
                text: text,
                serviceTier: serviceTier,
                instructions: instructions,
                multiAgent: multiAgent,
                compaction: compaction,
                defaultEnvironment: defaultEnvironment,
                metadata: metadata,
                name: name,
                tools: tools
            )
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedAgentResource { try await self.contract.agents.delete(agentId: self.agentId) }
}
