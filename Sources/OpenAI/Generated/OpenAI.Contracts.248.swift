public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.VectorStore {
    public struct FileBatches: Sendable {
        package let contract: OpenAIContracts.API
        package let vectorStoreId: String
    }
}

extension OpenAI.Path.VectorStore {
    public var fileBatches: OpenAI.Path.VectorStore.FileBatches { .init(contract: contract, vectorStoreId: vectorStoreId) }
}

extension OpenAI.Path.VectorStore.FileBatches {
    public func create(
        fileIds: [String]? = nil,
        files: [OpenAI.CreateVectorStoreFileRequest]? = nil,
        chunkingStrategy: OpenAI.ChunkingStrategyRequestParam? = nil,
        attributes: [String: OpenAIContracts3.VectorStores.FileBatches.Request.Create.Attributes]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject {
        try await self.contract.vectorStores.fileBatches.create(
            vectorStoreId: self.vectorStoreId,
            OpenAIContracts3.VectorStores.FileBatches.Request.Create(fileIds: fileIds, files: files, chunkingStrategy: chunkingStrategy, attributes: attributes)
        )
    }
}
