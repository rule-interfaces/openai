public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session {
    public struct Events: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public var events: OpenAI.Path.Agents.Session.Events { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Agents.Session.Events {
    public func get(includeObfuscation: Bool? = nil) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.SessionEvent, OpenAI.Failure> {
        try await self.contract.agents.sessions.events.get(sessionId: self.sessionId, OpenAIContracts4.Agents.Sessions.Events.Request.GetQuery(includeObfuscation: includeObfuscation))
    }

    public func update(_ headers: OpenAIContracts4.Agents.Sessions.Events.Request.UpdateHeaders, _ request: OpenAIContracts4.Agents.Sessions.Events.Request.Update) async throws(OpenAI.Failure) {
        try await self.contract.agents.sessions.events.update(sessionId: self.sessionId, headers, request)
    }
}
