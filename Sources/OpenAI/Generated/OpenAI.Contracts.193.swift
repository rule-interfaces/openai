public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Agents.Session {
    public struct Turns: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public var turns: OpenAI.Path.Agents.Session.Turns { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Agents.Session.Turns {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Turns.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionTurnListResource {
        try await self.contract.agents.sessions.turns.list(sessionId: self.sessionId, OpenAIContracts4.Agents.Sessions.Turns.Request.ListQuery(limit: limit, order: order, after: after))
    }
}
