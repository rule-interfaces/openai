public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Realtime {
    public struct ClientSecrets: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Realtime {
    public var clientSecrets: OpenAI.Path.Realtime.ClientSecrets { .init(contract: contract) }
}

extension OpenAI.Path.Realtime.ClientSecrets {
    public func create(
        expiresAfter: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.ExpiresAfter? = nil,
        session: OpenAIContracts3.Realtime.ClientSecrets.Request.Create.Session? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RealtimeCreateClientSecretResponse {
        try await self.contract.realtime.clientSecrets.create(OpenAIContracts3.Realtime.ClientSecrets.Request.Create(expiresAfter: expiresAfter, session: session))
    }
}
