import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Agents.Session.Outcome {
    public struct Evaluation: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let outcomeId: String
        package let evaluationId: String
    }
}

extension OpenAI.Path.Agents.Session.Outcome {
    public func evaluation(_ evaluationId: String) -> OpenAI.Path.Agents.Session.Outcome.Evaluation {
        .init(contract: contract, sessionId: sessionId, outcomeId: outcomeId, evaluationId: evaluationId)
    }
}

extension OpenAI.Path.Agents.Session.Outcome.Evaluation {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OutcomeEvaluationResource {
        try await self.contract.agents.sessions.outcomes.evaluations.get(sessionId: self.sessionId, outcomeId: self.outcomeId, evaluationId: self.evaluationId)
    }
}
