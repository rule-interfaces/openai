public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct VectorStore: Sendable {
        package let contract: OpenAIContracts.API
        package let vectorStoreId: String
    }
}

extension OpenAI.Path {
    public func vectorStore(_ vectorStoreId: String) -> OpenAI.Path.VectorStore { .init(contract: contract, vectorStoreId: vectorStoreId) }
}

extension OpenAI.Path.VectorStore {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject { try await self.contract.vectorStores.get(vectorStoreId: self.vectorStoreId) }

    public func update(
        name: String? = nil,
        expiresAfter: OpenAIContracts3.VectorStores.Request.Update.ExpiresAfter? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject {
        try await self.contract.vectorStores.update(vectorStoreId: self.vectorStoreId, OpenAIContracts3.VectorStores.Request.Update(name: name, expiresAfter: expiresAfter, metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteVectorStoreResponse { try await self.contract.vectorStores.delete(vectorStoreId: self.vectorStoreId) }

    public func search(
        query: OpenAIContracts3.VectorStores.Request.Search.Query,
        rewriteQuery: Bool? = nil,
        maxNumResults: Int64? = nil,
        filters: OpenAIContracts3.VectorStores.Request.Search.Filters? = nil,
        rankingOptions: OpenAIContracts3.VectorStores.Request.Search.RankingOptions? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreSearchResultsPage {
        try await self.contract.vectorStores.search(
            vectorStoreId: self.vectorStoreId,
            OpenAIContracts3.VectorStores.Request.Search(query: query, rewriteQuery: rewriteQuery, maxNumResults: maxNumResults, filters: filters, rankingOptions: rankingOptions)
        )
    }
}
