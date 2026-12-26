public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct Embeddings: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var embeddings: OpenAI.Path.Embeddings { .init(contract: contract) }
}

extension OpenAI.Path.Embeddings {
    public func create(
        input: OpenAIContracts2.Embeddings.Request.Create.Input,
        model: OpenAIContracts2.Embeddings.Request.Create.Model,
        encodingFormat: OpenAIContracts2.Embeddings.Request.Create.EncodingFormat? = nil,
        dimensions: Int64? = nil,
        user: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.CreateEmbeddingResponse {
        try await self.contract.embeddings.create(OpenAIContracts2.Embeddings.Request.Create(input: input, model: model, encodingFormat: encodingFormat, dimensions: dimensions, user: user))
    }
}
