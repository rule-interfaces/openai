import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Agents.Session.Subagent {
    public struct Turn: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let subagentId: String
        package let turnId: String
    }
}

extension OpenAI.Path.Agents.Session.Subagent {
    public func turn(_ turnId: String) -> OpenAI.Path.Agents.Session.Subagent.Turn { .init(contract: contract, sessionId: sessionId, subagentId: subagentId, turnId: turnId) }
}

extension OpenAI.Path.Agents.Session.Subagent.Turn {
    public func get() async throws(OpenAI.Failure) -> OpenAI.TurnResource {
        try await self.contract.agents.sessions.subagents.turns.get(sessionId: self.sessionId, subagentId: self.subagentId, turnId: self.turnId)
    }
}
