public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Agents.Session.Outcome {
    public struct Evaluations: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let outcomeId: String
    }
}

extension OpenAI.Path.Agents.Session.Outcome {
    public var evaluations: OpenAI.Path.Agents.Session.Outcome.Evaluations { .init(contract: contract, sessionId: sessionId, outcomeId: outcomeId) }
}

extension OpenAI.Path.Agents.Session.Outcome.Evaluations {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.OutcomeEvaluationListResource {
        try await self.contract.agents.sessions.outcomes.evaluations.list(
            sessionId: self.sessionId,
            outcomeId: self.outcomeId,
            OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery(limit: limit, order: order, after: after)
        )
    }
}
