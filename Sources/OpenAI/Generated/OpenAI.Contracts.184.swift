import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Agents {
    public struct Environment: Sendable {
        package let contract: OpenAIContracts.API
        package let environmentId: String
    }
}

extension OpenAI.Path.Agents {
    public func environment(_ environmentId: String) -> OpenAI.Path.Agents.Environment { .init(contract: contract, environmentId: environmentId) }
}

extension OpenAI.Path.Agents.Environment {
    public func get() async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource { try await self.contract.agents.environments.get(environmentId: self.environmentId) }
}
