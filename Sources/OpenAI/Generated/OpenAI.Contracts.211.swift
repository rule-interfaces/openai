extension OpenAI.Path {
    public struct Model: Sendable {
        let contract: OpenAI.API
        let model: String
        public func get() async throws(OpenAI.Failure) -> OpenAI.Model { try await self.contract.models.get(model: self.model) }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteModelResponse { try await self.contract.models.delete(model: self.model) }
    }
}
