public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Agents {
    public struct Session: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents {
    public func session(_ sessionId: String) -> OpenAI.Path.Agents.Session { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Agents.Session {
    public func get() async throws(OpenAI.Failure) -> OpenAI.SessionResource { try await self.contract.agents.sessions.get(sessionId: self.sessionId) }

    public func update(
        expiresAfter: OpenAI.SessionExpirationParam? = nil,
        accessPrograms: OpenAI.AccessProgramsUpdateParam? = nil,
        promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
        vaultIds: [String]? = nil,
        review: OpenAIContracts4.Agents.Sessions.Request.Update.Review? = nil,
        spendControl: OpenAI.SessionBudgetControlParams? = nil,
        agent: OpenAI.UpdateSessionAgentParam? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionResource {
        try await self.contract.agents.sessions.update(
            sessionId: self.sessionId,
            OpenAIContracts4.Agents.Sessions.Request.Update(
                expiresAfter: expiresAfter,
                accessPrograms: accessPrograms,
                promptCacheOptions: promptCacheOptions,
                vaultIds: vaultIds,
                review: review,
                spendControl: spendControl,
                agent: agent,
                metadata: metadata
            )
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSessionResource { try await self.contract.agents.sessions.delete(sessionId: self.sessionId) }
}
