public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct VectorStores: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var vectorStores: OpenAI.Path.VectorStores { .init(contract: contract) }
}

extension OpenAI.Path.VectorStores {
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts3.VectorStores.Request.GetQueryQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoresResponse {
        try await self.contract.vectorStores.get(OpenAIContracts3.VectorStores.Request.GetQueryQuery(limit: limit, order: order, after: after, before: before))
    }

    public func create(
        fileIds: [String]? = nil,
        name: String? = nil,
        description: String? = nil,
        expiresAfter: OpenAI.VectorStoreExpirationAfter? = nil,
        chunkingStrategy: OpenAIContracts3.VectorStores.Request.Create.ChunkingStrategy? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject {
        try await self.contract.vectorStores.create(
            OpenAIContracts3.VectorStores.Request.Create(fileIds: fileIds, name: name, description: description, expiresAfter: expiresAfter, chunkingStrategy: chunkingStrategy, metadata: metadata)
        )
    }
}
