public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.VectorStore.Batch {
    public struct Files: Sendable {
        package let contract: OpenAIContracts.API
        package let vectorStoreId: String
        package let batchId: String
    }
}

extension OpenAI.Path.VectorStore.Batch {
    public var files: OpenAI.Path.VectorStore.Batch.Files { .init(contract: contract, vectorStoreId: vectorStoreId, batchId: batchId) }
}

extension OpenAI.Path.VectorStore.Batch.Files {
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        filter: OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Filter? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoreFilesResponse {
        try await self.contract.vectorStores.fileBatches.files.get(
            vectorStoreId: self.vectorStoreId,
            batchId: self.batchId,
            OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery(limit: limit, order: order, after: after, before: before, filter: filter)
        )
    }
}
