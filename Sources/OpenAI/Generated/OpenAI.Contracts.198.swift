public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session.Subagent.Turn {
    public struct Items: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let subagentId: String
        package let turnId: String
    }
}

extension OpenAI.Path.Agents.Session.Subagent.Turn {
    public var items: OpenAI.Path.Agents.Session.Subagent.Turn.Items { .init(contract: contract, sessionId: sessionId, subagentId: subagentId, turnId: turnId) }
}

extension OpenAI.Path.Agents.Session.Subagent.Turn.Items {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
        try await self.contract.agents.sessions.subagents.turns.items.list(
            sessionId: self.sessionId,
            subagentId: self.subagentId,
            turnId: self.turnId,
            OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery(limit: limit, order: order, after: after)
        )
    }
}
