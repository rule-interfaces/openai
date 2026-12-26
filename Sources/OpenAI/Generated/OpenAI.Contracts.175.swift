import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.HistoryStores.Item {
    public struct Sessions: Sendable {
        package let contract: OpenAIContracts.API
        package let storeId: String
    }
}

extension OpenAI.Path.Agents.HistoryStores.Item {
    public var sessions: OpenAI.Path.Agents.HistoryStores.Item.Sessions { .init(contract: contract, storeId: storeId) }
}

extension OpenAI.Path.Agents.HistoryStores.Item.Sessions {
    public func get(limit: Int64? = nil, page: String? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreSessionList {
        try await self.contract.agents.historyStores.sessions.get(storeId: self.storeId, OpenAIContracts4.Agents.HistoryStores.Sessions.Request.GetQuery(limit: limit, page: page))
    }
}
