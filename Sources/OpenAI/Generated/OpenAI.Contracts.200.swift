public import Byte
import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session.Artifact {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
        package let artifactId: String
    }
}

extension OpenAI.Path.Agents.Session.Artifact {
    public var content: OpenAI.Path.Agents.Session.Artifact.Content { .init(contract: contract, sessionId: sessionId, artifactId: artifactId) }
}

extension OpenAI.Path.Agents.Session.Artifact.Content {
    public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.agents.sessions.artifacts.content.get(sessionId: self.sessionId, artifactId: self.artifactId) }
}
