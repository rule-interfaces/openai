extension OpenAI.Path {
    public struct VectorStore: Sendable {
        let contract: OpenAI.API
        let vectorStoreId: String
        public var fileBatches: OpenAI.Path.VectorStore.FileBatches { .init(contract: contract, vectorStoreId: vectorStoreId) }
        public var files: OpenAI.Path.VectorStore.Files { .init(contract: contract, vectorStoreId: vectorStoreId) }
        public func batch(_ batchId: String) -> OpenAI.Path.VectorStore.Batch { .init(contract: contract, vectorStoreId: vectorStoreId, batchId: batchId) }
        public func file(_ fileId: String) -> OpenAI.Path.VectorStore.File { .init(contract: contract, vectorStoreId: vectorStoreId, fileId: fileId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject { try await self.contract.vectorStores.get(vectorStoreId: self.vectorStoreId) }
        public func update(
            name: String? = nil,
            expiresAfter: OpenAI.API.VectorStores.Request.Update.ExpiresAfter? = nil,
            metadata: [String: String]? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject {
            try await self.contract.vectorStores.update(vectorStoreId: self.vectorStoreId, OpenAI.API.VectorStores.Request.Update(name: name, expiresAfter: expiresAfter, metadata: metadata))
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteVectorStoreResponse { try await self.contract.vectorStores.delete(vectorStoreId: self.vectorStoreId) }
        public func search(
            query: OpenAI.API.VectorStores.Request.Search.Query,
            rewriteQuery: Bool? = nil,
            maxNumResults: Int64? = nil,
            filters: OpenAI.API.VectorStores.Request.Search.Filters? = nil,
            rankingOptions: OpenAI.API.VectorStores.Request.Search.RankingOptions? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreSearchResultsPage {
            try await self.contract.vectorStores.search(
                vectorStoreId: self.vectorStoreId,
                OpenAI.API.VectorStores.Request.Search(query: query, rewriteQuery: rewriteQuery, maxNumResults: maxNumResults, filters: filters, rankingOptions: rankingOptions)
            )
        }

        public struct FileBatches: Sendable {
            let contract: OpenAI.API
            let vectorStoreId: String
            public func create(
                fileIds: [String]? = nil,
                files: [OpenAI.CreateVectorStoreFileRequest]? = nil,
                chunkingStrategy: OpenAI.ChunkingStrategyRequestParam? = nil,
                attributes: [String: OpenAI.API.VectorStores.FileBatches.Request.Create.Attributes]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject {
                try await self.contract.vectorStores.fileBatches.create(
                    vectorStoreId: self.vectorStoreId,
                    OpenAI.API.VectorStores.FileBatches.Request.Create(fileIds: fileIds, files: files, chunkingStrategy: chunkingStrategy, attributes: attributes)
                )
            }
        }

        public struct Files: Sendable {
            let contract: OpenAI.API
            let vectorStoreId: String
            public func get(
                limit: Int64? = nil,
                order: OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Order? = nil,
                after: String? = nil,
                before: String? = nil,
                filter: OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Filter? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoreFilesResponse {
                try await self.contract.vectorStores.files.get(
                    vectorStoreId: self.vectorStoreId,
                    OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery(limit: limit, order: order, after: after, before: before, filter: filter)
                )
            }
            public func create(
                fileId: String,
                chunkingStrategy: OpenAI.ChunkingStrategyRequestParam? = nil,
                attributes: [String: OpenAI.API.VectorStores.Files.Request.Create.Attributes]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject {
                try await self.contract.vectorStores.files.create(
                    vectorStoreId: self.vectorStoreId,
                    OpenAI.API.VectorStores.Files.Request.Create(fileId: fileId, chunkingStrategy: chunkingStrategy, attributes: attributes)
                )
            }
        }

        public struct Batch: Sendable {
            let contract: OpenAI.API
            let vectorStoreId: String
            let batchId: String
            public var files: OpenAI.Path.VectorStore.Batch.Files { .init(contract: contract, vectorStoreId: vectorStoreId, batchId: batchId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject {
                try await self.contract.vectorStores.fileBatches.get(vectorStoreId: self.vectorStoreId, batchId: self.batchId)
            }
            public func cancel() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject {
                try await self.contract.vectorStores.fileBatches.cancel(vectorStoreId: self.vectorStoreId, batchId: self.batchId)
            }

            public struct Files: Sendable {
                let contract: OpenAI.API
                let vectorStoreId: String
                let batchId: String
                public func get(
                    limit: Int64? = nil,
                    order: OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery.Order? = nil,
                    after: String? = nil,
                    before: String? = nil,
                    filter: OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery.Filter? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoreFilesResponse {
                    try await self.contract.vectorStores.fileBatches.files.get(
                        vectorStoreId: self.vectorStoreId,
                        batchId: self.batchId,
                        OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery(limit: limit, order: order, after: after, before: before, filter: filter)
                    )
                }
            }
        }

        public struct File: Sendable {
            let contract: OpenAI.API
            let vectorStoreId: String
            let fileId: String
            public var content: OpenAI.Path.VectorStore.File.Content { .init(contract: contract, vectorStoreId: vectorStoreId, fileId: fileId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject { try await self.contract.vectorStores.files.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId) }
            public func update(attributes: [String: OpenAI.API.VectorStores.Files.Request.Update.Attributes]? = nil) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject {
                try await self.contract.vectorStores.files.update(vectorStoreId: self.vectorStoreId, fileId: self.fileId, OpenAI.API.VectorStores.Files.Request.Update(attributes: attributes))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteVectorStoreFileResponse {
                try await self.contract.vectorStores.files.delete(vectorStoreId: self.vectorStoreId, fileId: self.fileId)
            }

            public struct Content: Sendable {
                let contract: OpenAI.API
                let vectorStoreId: String
                let fileId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileContentResponse {
                    try await self.contract.vectorStores.files.content.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId)
                }
            }
        }
    }
}
