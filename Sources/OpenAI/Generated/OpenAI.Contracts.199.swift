import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Agents.Session {
    public struct Artifact: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let artifactId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public func artifact(_ artifactId: String) -> OpenAI.Path.Agents.Session.Artifact { .init(contract: contract, sessionId: sessionId, artifactId: artifactId) }
}

extension OpenAI.Path.Agents.Session.Artifact {
    public func get() async throws(OpenAI.Failure) -> OpenAI.SessionArtifactResource { try await self.contract.agents.sessions.artifacts.get(sessionId: self.sessionId, artifactId: self.artifactId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSessionArtifactResource {
        try await self.contract.agents.sessions.artifacts.delete(sessionId: self.sessionId, artifactId: self.artifactId)
    }
}
