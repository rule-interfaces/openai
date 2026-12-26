import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path.Live {
    public struct Session: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Live {
    public func session(_ sessionId: String) -> OpenAI.Path.Live.Session { .init(contract: contract, sessionId: sessionId) }
}

extension OpenAI.Path.Live.Session {
    public func accept(session: OpenAI.LiveCallAcceptSession) async throws(OpenAI.Failure) {
        try await self.contract.live.sessions.accept(sessionId: self.sessionId, OpenAIContracts3.Live.Sessions.Request.Accept(session: session))
    }

    public func fork(transport: OpenAI.LiveWebRTCTransport, session: OpenAI.LiveMediaSessionForkParams? = nil) async throws(OpenAI.Failure) -> OpenAI.LiveCreateResponse {
        try await self.contract.live.sessions.fork(sessionId: self.sessionId, OpenAIContracts3.Live.Sessions.Request.Fork(transport: transport, session: session))
    }

    public func hangup() async throws(OpenAI.Failure) { try await self.contract.live.sessions.hangup(sessionId: self.sessionId) }

    public func refer(targetUri: String) async throws(OpenAI.Failure) {
        try await self.contract.live.sessions.refer(sessionId: self.sessionId, OpenAIContracts3.Live.Sessions.Request.Refer(targetUri: targetUri))
    }

    public func reject(statusCode: Int64) async throws(OpenAI.Failure) {
        try await self.contract.live.sessions.reject(sessionId: self.sessionId, OpenAIContracts3.Live.Sessions.Request.Reject(statusCode: statusCode))
    }
}
