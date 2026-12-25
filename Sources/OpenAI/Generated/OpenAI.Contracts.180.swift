extension OpenAI.Path {
    public struct Embeddings: Sendable {
        let contract: OpenAI.API
        public func create(
            input: OpenAI.API.Embeddings.Request.Create.Input,
            model: OpenAI.API.Embeddings.Request.Create.Model,
            encodingFormat: OpenAI.API.Embeddings.Request.Create.EncodingFormat? = nil,
            dimensions: Int64? = nil,
            user: String? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.CreateEmbeddingResponse {
            try await self.contract.embeddings.create(OpenAI.API.Embeddings.Request.Create(input: input, model: model, encodingFormat: encodingFormat, dimensions: dimensions, user: user))
        }
    }
}
