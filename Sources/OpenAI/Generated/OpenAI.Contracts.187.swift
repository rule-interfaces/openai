public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session {
    public struct Subagents: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public var subagents: OpenAI.Path.Agents.Session.Subagents { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Agents.Session.Subagents {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAIContracts4.Agents.Sessions.Subagents.Reply.List {
        try await self.contract.agents.sessions.subagents.list(sessionId: self.sessionId, OpenAIContracts4.Agents.Sessions.Subagents.Request.ListQuery(limit: limit, order: order, after: after))
    }
}
