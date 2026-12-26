import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path.Agents.MemoryStores.Item {
    public struct Notes: Sendable {
        package let contract: OpenAIContracts.API
        package let storeId: String
    }
}

extension OpenAI.Path.Agents.MemoryStores.Item {
    public var notes: OpenAI.Path.Agents.MemoryStores.Item.Notes { .init(contract: contract, storeId: storeId) }
}

extension OpenAI.Path.Agents.MemoryStores.Item.Notes {
    public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteList {
        try await self.contract.agents.memoryStores.notes.list(storeId: self.storeId, OpenAIContracts4.Agents.MemoryStores.Notes.Request.ListQuery(limit: limit, after: after))
    }

    public func create(path: String, content: String) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource {
        try await self.contract.agents.memoryStores.notes.create(storeId: self.storeId, OpenAIContracts4.Agents.MemoryStores.Notes.Request.Create(path: path, content: content))
    }
}
