import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Agents {
    public struct HistoryStores: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Agents {
    public var historyStores: OpenAI.Path.Agents.HistoryStores { .init(contract: contract) }
}

extension OpenAI.Path.Agents.HistoryStores {
    public func get(limit: Int64? = nil, page: String? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreList {
        try await self.contract.agents.historyStores.get(OpenAIContracts4.Agents.HistoryStores.Request.GetQueryQuery(limit: limit, page: page))
    }

    public func create(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource {
        try await self.contract.agents.historyStores.create(OpenAIContracts4.Agents.HistoryStores.Request.Create(name: name, metadata: metadata))
    }
}
