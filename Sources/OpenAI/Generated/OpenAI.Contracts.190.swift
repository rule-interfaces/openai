public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session {
    public struct Items: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public var items: OpenAI.Path.Agents.Session.Items { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Agents.Session.Items {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Items.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
        try await self.contract.agents.sessions.items.list(sessionId: self.sessionId, OpenAIContracts4.Agents.Sessions.Items.Request.ListQuery(limit: limit, order: order, after: after))
    }
}
