extension OpenAI.Path {
    public struct VectorStores: Sendable {
        let contract: OpenAI.API
        public func get(
            limit: Int64? = nil,
            order: OpenAI.API.VectorStores.Request.GetQueryQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoresResponse {
            try await self.contract.vectorStores.get(OpenAI.API.VectorStores.Request.GetQueryQuery(limit: limit, order: order, after: after, before: before))
        }
        public func create(
            fileIds: [String]? = nil,
            name: String? = nil,
            description: String? = nil,
            expiresAfter: OpenAI.VectorStoreExpirationAfter? = nil,
            chunkingStrategy: OpenAI.API.VectorStores.Request.Create.ChunkingStrategy? = nil,
            metadata: [String: String]? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject {
            try await self.contract.vectorStores.create(
                OpenAI.API.VectorStores.Request.Create(fileIds: fileIds, name: name, description: description, expiresAfter: expiresAfter, chunkingStrategy: chunkingStrategy, metadata: metadata)
            )
        }
    }
}
