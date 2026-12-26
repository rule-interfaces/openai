public import Byte
import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Live.Session {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Live.Session {
    public var content: OpenAI.Path.Live.Session.Content { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Live.Session.Content {
    public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.live.sessions.content.get(sessionId: self.sessionId) }
}
