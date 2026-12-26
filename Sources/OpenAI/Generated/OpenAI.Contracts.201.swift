public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session {
    public struct Outcome: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let outcomeId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public func outcome(_ outcomeId: String) -> OpenAI.Path.Agents.Session.Outcome { .init(contract: contract, sessionId: sessionId, outcomeId: outcomeId) }
}
