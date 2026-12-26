public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Agents.Session {
    public struct Traces: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public var traces: OpenAI.Path.Agents.Session.Traces { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Agents.Session.Traces {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Traces.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SessionTraceListResource {
        try await self.contract.agents.sessions.traces.list(sessionId: self.sessionId, OpenAIContracts4.Agents.Sessions.Traces.Request.ListQuery(limit: limit, order: order, after: after))
    }
}
