public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Realtime.Translations {
    public struct ClientSecrets: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Realtime.Translations {
    public var clientSecrets: OpenAI.Path.Realtime.Translations.ClientSecrets { .init(contract: contract) }
}

extension OpenAI.Path.Realtime.Translations.ClientSecrets {
    public func create(
        session: OpenAI.RealtimeTranslationSessionCreateRequest,
        expiresAfter: OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranslationClientSecretCreateResponse {
        try await self.contract.realtime.translations.clientSecrets.create(OpenAIContracts3.Realtime.Translations.ClientSecrets.Request.Create(session: session, expiresAfter: expiresAfter))
    }
}
