import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Agents.MemoryStores {
    public struct Item: Sendable {
        package let contract: OpenAIContracts.API
        package let storeId: String
    }
}

extension OpenAI.Path.Agents.MemoryStores {
    public func callAsFunction(_ storeId: String) -> OpenAI.Path.Agents.MemoryStores.Item { .init(contract: contract, storeId: storeId) }
}

extension OpenAI.Path.Agents.MemoryStores.Item {
    public func get() async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource { try await self.contract.agents.memoryStores.get(storeId: self.storeId) }

    public func update(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource {
        try await self.contract.agents.memoryStores.update(storeId: self.storeId, OpenAIContracts4.Agents.MemoryStores.Request.Update(name: name, metadata: metadata))
    }
}
