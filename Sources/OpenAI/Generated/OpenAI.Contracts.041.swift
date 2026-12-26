public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Images {
    public struct Variations: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Images {
    public var variations: OpenAI.Path.Images.Variations { .init(contract: contract) }
}

extension OpenAI.Path.Images.Variations {
    public func create(
        image: HTTP.Body.Multipart.File,
        model: String? = nil,
        n: Int64? = nil,
        responseFormat: OpenAIContracts3.Images.Variations.Request.Create.Values.ResponseFormat? = nil,
        size: OpenAIContracts3.Images.Variations.Request.Create.Values.Size? = nil,
        user: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
        try await self.contract.images.variations.create(OpenAIContracts3.Images.Variations.Request.Create(image: image, model: model, n: n, responseFormat: responseFormat, size: size, user: user))
    }
}
