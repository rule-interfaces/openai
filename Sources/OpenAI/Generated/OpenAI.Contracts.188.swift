public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Agents.Session {
    public struct Artifacts: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public var artifacts: OpenAI.Path.Agents.Session.Artifacts { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Agents.Session.Artifacts {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery.Order? = nil,
        after: String? = nil,
        environmentId: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionArtifactListResource {
        try await self.contract.agents.sessions.artifacts.list(
            sessionId: self.sessionId,
            OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery(limit: limit, order: order, after: after, environmentId: environmentId)
        )
    }
}
