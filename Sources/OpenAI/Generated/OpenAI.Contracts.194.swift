import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Agents.Session {
    public struct Subagent: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let subagentId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public func subagent(_ subagentId: String) -> OpenAI.Path.Agents.Session.Subagent { .init(contract: contract, sessionId: sessionId, subagentId: subagentId) }
}

extension OpenAI.Path.Agents.Session.Subagent {
    public func get() async throws(OpenAI.Failure) -> OpenAI.SubagentResource { try await self.contract.agents.sessions.subagents.get(sessionId: self.sessionId, subagentId: self.subagentId) }
}
