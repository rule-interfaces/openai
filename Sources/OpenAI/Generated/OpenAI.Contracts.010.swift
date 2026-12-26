public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Audio {
    public struct Translations: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Audio {
    public var translations: OpenAI.Path.Audio.Translations { .init(contract: contract) }
}

extension OpenAI.Path.Audio.Translations {
    public func create(
        file: HTTP.Body.Multipart.File,
        model: String,
        prompt: String? = nil,
        responseFormat: OpenAIContracts2.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
        temperature: Double? = nil
    ) async throws(OpenAI.Failure) -> OpenAIContracts2.Audio.Translations.Reply.Create {
        try await self.contract.audio.translations.create(
            OpenAIContracts2.Audio.Translations.Request.Create(file: file, model: model, prompt: prompt, responseFormat: responseFormat, temperature: temperature)
        )
    }
}
