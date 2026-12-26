public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Agents.Session.Subagent {
    public struct Turns: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let subagentId: String
    }
}

extension OpenAI.Path.Agents.Session.Subagent {
    public var turns: OpenAI.Path.Agents.Session.Subagent.Turns { .init(contract: contract, sessionId: sessionId, subagentId: subagentId) }
}

extension OpenAI.Path.Agents.Session.Subagent.Turns {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionTurnListResource {
        try await self.contract.agents.sessions.subagents.turns.list(
            sessionId: self.sessionId,
            subagentId: self.subagentId,
            OpenAIContracts4.Agents.Sessions.Subagents.Turns.Request.ListQuery(limit: limit, order: order, after: after)
        )
    }
}
