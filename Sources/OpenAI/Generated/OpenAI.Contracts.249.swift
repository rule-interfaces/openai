public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.VectorStore {
    public struct Files: Sendable {
        package let contract: OpenAIContracts.API
        package let vectorStoreId: String
    }
}

extension OpenAI.Path.VectorStore {
    public var files: OpenAI.Path.VectorStore.Files { .init(contract: contract, vectorStoreId: vectorStoreId) }
}

extension OpenAI.Path.VectorStore.Files {
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts3.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        filter: OpenAIContracts3.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Filter? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoreFilesResponse {
        try await self.contract.vectorStores.files.get(
            vectorStoreId: self.vectorStoreId,
            OpenAIContracts3.VectorStores.Files.Request.GetVectorStoreIdQueryQuery(limit: limit, order: order, after: after, before: before, filter: filter)
        )
    }

    public func create(
        fileId: String,
        chunkingStrategy: OpenAI.ChunkingStrategyRequestParam? = nil,
        attributes: [String: OpenAIContracts3.VectorStores.Files.Request.Create.Attributes]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject {
        try await self.contract.vectorStores.files.create(
            vectorStoreId: self.vectorStoreId,
            OpenAIContracts3.VectorStores.Files.Request.Create(fileId: fileId, chunkingStrategy: chunkingStrategy, attributes: attributes)
        )
    }
}
