public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session.Subagent {
    public struct Items: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let subagentId: String
    }
}

extension OpenAI.Path.Agents.Session.Subagent {
    public var items: OpenAI.Path.Agents.Session.Subagent.Items { .init(contract: contract, sessionId: sessionId, subagentId: subagentId) }
}

extension OpenAI.Path.Agents.Session.Subagent.Items {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Subagents.Items.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
        try await self.contract.agents.sessions.subagents.items.list(
            sessionId: self.sessionId,
            subagentId: self.subagentId,
            OpenAIContracts4.Agents.Sessions.Subagents.Items.Request.ListQuery(limit: limit, order: order, after: after)
        )
    }
}
