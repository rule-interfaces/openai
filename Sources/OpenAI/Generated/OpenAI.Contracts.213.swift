public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Container: Sendable {
        package let contract: OpenAIContracts.API
        package let containerId: String
    }
}

extension OpenAI.Path {
    public func container(_ containerId: String) -> OpenAI.Path.Container { .init(contract: contract, containerId: containerId) }
}

extension OpenAI.Path.Container {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ContainerResource { try await self.contract.containers.get(containerId: self.containerId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAIContracts2.Containers.Reply.Delete { try await self.contract.containers.delete(containerId: self.containerId) }
}
