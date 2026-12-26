import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path.Agents {
    public struct MemoryStores: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Agents {
    public var memoryStores: OpenAI.Path.Agents.MemoryStores { .init(contract: contract) }
}

extension OpenAI.Path.Agents.MemoryStores {
    public func get(limit: Int64? = nil, page: String? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreList {
        try await self.contract.agents.memoryStores.get(OpenAIContracts4.Agents.MemoryStores.Request.GetQueryQuery(limit: limit, page: page))
    }

    public func create(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource {
        try await self.contract.agents.memoryStores.create(OpenAIContracts4.Agents.MemoryStores.Request.Create(name: name, metadata: metadata))
    }
}
