public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Live {
    public struct Sessions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Live {
    public var sessions: OpenAI.Path.Live.Sessions { .init(contract: contract) }
}

extension OpenAI.Path.Live.Sessions {
    public func create(
        session: OpenAI.LiveMediaSessionCreateParams,
        transport: OpenAIContracts3.Live.Sessions.Request.Create.Transport
    ) async throws(OpenAI.Failure) -> OpenAI.LiveSessionCreateResponse {
        try await self.contract.live.sessions.create(OpenAIContracts3.Live.Sessions.Request.Create(session: session, transport: transport))
    }
}
