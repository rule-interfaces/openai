extension OpenAI.Path {
    public struct Batches: Sendable {
        let contract: OpenAI.API
        public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ListBatchesResponse {
            try await self.contract.batches.list(OpenAI.API.Batches.Request.ListQuery(after: after, limit: limit))
        }
        public func create(
            inputFileId: String,
            endpoint: OpenAI.API.Batches.Request.Create.Endpoint,
            completionWindow: String,
            metadata: [String: String]? = nil,
            outputExpiresAfter: OpenAI.BatchFileExpirationAfter? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.Batch {
            try await self.contract.batches.create(
                OpenAI.API.Batches.Request.Create(inputFileId: inputFileId, endpoint: endpoint, completionWindow: completionWindow, metadata: metadata, outputExpiresAfter: outputExpiresAfter)
            )
        }
    }
}
