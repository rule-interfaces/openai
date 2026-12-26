import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Chatkit {
    public struct Sessions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Chatkit {
    public var sessions: OpenAI.Path.Chatkit.Sessions { .init(contract: contract) }
}

extension OpenAI.Path.Chatkit.Sessions {
    public func create(
        workflow: OpenAI.WorkflowParam,
        user: String,
        expiresAfter: OpenAI.ExpiresAfterParam? = nil,
        rateLimits: OpenAI.RateLimitsParam? = nil,
        chatkitConfiguration: OpenAI.ChatkitConfigurationParam? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ChatSessionResource {
        try await self.contract.chatkit.sessions.create(
            OpenAIContracts4.Chatkit.Sessions.Request.Create(workflow: workflow, user: user, expiresAfter: expiresAfter, rateLimits: rateLimits, chatkitConfiguration: chatkitConfiguration)
        )
    }
}
