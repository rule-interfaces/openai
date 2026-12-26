public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Agents {
    public struct Sessions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Agents {
    public var sessions: OpenAI.Path.Agents.Sessions { .init(contract: contract) }
}

extension OpenAI.Path.Agents.Sessions {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Request.ListQuery.Order? = nil,
        after: String? = nil,
        agentId: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionListResource {
        try await self.contract.agents.sessions.list(OpenAIContracts4.Agents.Sessions.Request.ListQuery(limit: limit, order: order, after: after, agentId: agentId, metadata: metadata))
    }

    public func create(
        environment: OpenAI.EnvironmentParam? = nil,
        events: [OpenAI.SessionInputParam]? = nil,
        expiresAfter: OpenAI.SessionExpirationParam? = nil,
        review: OpenAIContracts4.Agents.Sessions.Request.Create.Review? = nil,
        spendControl: OpenAI.SessionBudgetControlParams? = nil,
        metadata: [String: String]? = nil,
        agent: OpenAI.BetaSessionAgentParam? = nil,
        agentId: String? = nil,
        vaultIds: [String]? = nil,
        input: OpenAI.CreateSessionInputParam? = nil,
        accessPrograms: OpenAI.AccessProgramsParam2? = nil,
        promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
        streamOptions: OpenAI.SessionStreamOptionsParam? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionResource {
        try await self.contract.agents.sessions.create(
            OpenAIContracts4.Agents.Sessions.Request.Create(
                environment: environment,
                events: events,
                expiresAfter: expiresAfter,
                review: review,
                spendControl: spendControl,
                metadata: metadata,
                agent: agent,
                agentId: agentId,
                vaultIds: vaultIds,
                input: input,
                accessPrograms: accessPrograms,
                promptCacheOptions: promptCacheOptions,
                streamOptions: streamOptions
            )
        )
    }

    public func createStream(
        environment: OpenAI.EnvironmentParam? = nil,
        events: [OpenAI.SessionInputParam]? = nil,
        expiresAfter: OpenAI.SessionExpirationParam? = nil,
        review: OpenAIContracts4.Agents.Sessions.Request.Create.Review? = nil,
        spendControl: OpenAI.SessionBudgetControlParams? = nil,
        metadata: [String: String]? = nil,
        agent: OpenAI.BetaSessionAgentParam? = nil,
        agentId: String? = nil,
        vaultIds: [String]? = nil,
        input: OpenAI.CreateSessionInputParam? = nil,
        accessPrograms: OpenAI.AccessProgramsParam2? = nil,
        promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
        streamOptions: OpenAI.SessionStreamOptionsParam? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.SessionEvent, OpenAI.Failure> {
        try await self.contract.agents.sessions.createStream(
            OpenAIContracts4.Agents.Sessions.Request.Create(
                environment: environment,
                events: events,
                expiresAfter: expiresAfter,
                review: review,
                spendControl: spendControl,
                metadata: metadata,
                agent: agent,
                agentId: agentId,
                vaultIds: vaultIds,
                input: input,
                accessPrograms: accessPrograms,
                promptCacheOptions: promptCacheOptions,
                streamOptions: streamOptions
            )
        )
    }
}
