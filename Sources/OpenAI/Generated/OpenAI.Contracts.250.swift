import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.VectorStore {
    public struct Batch: Sendable {
        package let contract: OpenAIContracts.API
        package let vectorStoreId: String
        package let batchId: String
    }
}

extension OpenAI.Path.VectorStore {
    public func batch(_ batchId: String) -> OpenAI.Path.VectorStore.Batch { .init(contract: contract, vectorStoreId: vectorStoreId, batchId: batchId) }
}

extension OpenAI.Path.VectorStore.Batch {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject {
        try await self.contract.vectorStores.fileBatches.get(vectorStoreId: self.vectorStoreId, batchId: self.batchId)
    }

    public func cancel() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject {
        try await self.contract.vectorStores.fileBatches.cancel(vectorStoreId: self.vectorStoreId, batchId: self.batchId)
    }
}
