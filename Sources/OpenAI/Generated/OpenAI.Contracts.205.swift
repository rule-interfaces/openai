public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session.Turn {
    public struct Items: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let turnId: String
    }
}

extension OpenAI.Path.Agents.Session.Turn {
    public var items: OpenAI.Path.Agents.Session.Turn.Items { .init(contract: contract, sessionId: sessionId, turnId: turnId) }
}

extension OpenAI.Path.Agents.Session.Turn.Items {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Turns.Items.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
        try await self.contract.agents.sessions.turns.items.list(
            sessionId: self.sessionId,
            turnId: self.turnId,
            OpenAIContracts4.Agents.Sessions.Turns.Items.Request.ListQuery(limit: limit, order: order, after: after)
        )
    }
}
