import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Chatkit {
    public struct Session: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Chatkit {
    public func session(_ sessionId: String) -> OpenAI.Path.Chatkit.Session { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Chatkit.Session {
    public func cancel() async throws(OpenAI.Failure) -> OpenAI.ChatSessionResource { try await self.contract.chatkit.sessions.cancel(sessionId: self.sessionId) }
}
