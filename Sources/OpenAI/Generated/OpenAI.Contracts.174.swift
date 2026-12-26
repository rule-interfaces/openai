import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.HistoryStores {
    public struct Item: Sendable {
        package let contract: OpenAIContracts.API
        package let storeId: String
    }
}

extension OpenAI.Path.Agents.HistoryStores {
    public func callAsFunction(_ storeId: String) -> OpenAI.Path.Agents.HistoryStores.Item { .init(contract: contract, storeId: storeId) }
}

extension OpenAI.Path.Agents.HistoryStores.Item {
    public func get() async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource { try await self.contract.agents.historyStores.get(storeId: self.storeId) }

    public func update(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource {
        try await self.contract.agents.historyStores.update(storeId: self.storeId, OpenAIContracts4.Agents.HistoryStores.Request.Update(name: name, metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedHistoryStoreResource { try await self.contract.agents.historyStores.delete(storeId: self.storeId) }
}
