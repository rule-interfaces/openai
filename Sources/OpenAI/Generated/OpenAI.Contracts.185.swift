public import Byte

extension OpenAI.Path {
    public struct Live: Sendable {
        let contract: OpenAI.API
        public var sessions: OpenAI.Path.Live.Sessions { .init(contract: contract) }
        public func session(_ sessionId: String) -> OpenAI.Path.Live.Session { .init(contract: contract, sessionId: sessionId) }

        public struct Sessions: Sendable {
            let contract: OpenAI.API
            public func create(
                session: OpenAI.LiveMediaSessionCreateParams,
                transport: OpenAI.API.Live.Sessions.Request.Create.Transport
            ) async throws(OpenAI.Failure) -> OpenAI.LiveSessionCreateResponse {
                try await self.contract.live.sessions.create(OpenAI.API.Live.Sessions.Request.Create(session: session, transport: transport))
            }
        }

        public struct Session: Sendable {
            let contract: OpenAI.API
            let sessionId: String
            public var content: OpenAI.Path.Live.Session.Content { .init(contract: contract, sessionId: sessionId) }
            public func accept(session: OpenAI.LiveCallAcceptSession) async throws(OpenAI.Failure) {
                try await self.contract.live.sessions.accept(sessionId: self.sessionId, OpenAI.API.Live.Sessions.Request.Accept(session: session))
            }
            public func fork(transport: OpenAI.LiveWebRTCTransport, session: OpenAI.LiveMediaSessionForkParams? = nil) async throws(OpenAI.Failure) -> OpenAI.LiveCreateResponse {
                try await self.contract.live.sessions.fork(sessionId: self.sessionId, OpenAI.API.Live.Sessions.Request.Fork(transport: transport, session: session))
            }
            public func hangup() async throws(OpenAI.Failure) { try await self.contract.live.sessions.hangup(sessionId: self.sessionId) }
            public func refer(targetUri: String) async throws(OpenAI.Failure) {
                try await self.contract.live.sessions.refer(sessionId: self.sessionId, OpenAI.API.Live.Sessions.Request.Refer(targetUri: targetUri))
            }
            public func reject(statusCode: Int64) async throws(OpenAI.Failure) {
                try await self.contract.live.sessions.reject(sessionId: self.sessionId, OpenAI.API.Live.Sessions.Request.Reject(statusCode: statusCode))
            }

            public struct Content: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.live.sessions.content.get(sessionId: self.sessionId) }
            }
        }
    }
}
