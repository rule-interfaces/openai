extension OpenAI.Path {
    public struct Batch: Sendable {
        let contract: OpenAI.API
        let batchId: String
        public func get() async throws(OpenAI.Failure) -> OpenAI.Batch { try await self.contract.batches.get(batchId: self.batchId) }
        public func cancel() async throws(OpenAI.Failure) -> OpenAI.Batch { try await self.contract.batches.cancel(batchId: self.batchId) }
    }
}
