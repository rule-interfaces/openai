extension OpenAI.Path {
    public struct Chatkit: Sendable {
        let contract: OpenAI.API
        public var sessions: OpenAI.Path.Chatkit.Sessions { .init(contract: contract) }
        public var threads: OpenAI.Path.Chatkit.Threads { .init(contract: contract) }
        public func session(_ sessionId: String) -> OpenAI.Path.Chatkit.Session { .init(contract: contract, sessionId: sessionId) }
        public func thread(_ threadId: String) -> OpenAI.Path.Chatkit.Thread { .init(contract: contract, threadId: threadId) }

        public struct Sessions: Sendable {
            let contract: OpenAI.API
            public func create(
                workflow: OpenAI.WorkflowParam,
                user: String,
                expiresAfter: OpenAI.ExpiresAfterParam? = nil,
                rateLimits: OpenAI.RateLimitsParam? = nil,
                chatkitConfiguration: OpenAI.ChatkitConfigurationParam? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ChatSessionResource {
                try await self.contract.chatkit.sessions.create(
                    OpenAI.API.Chatkit.Sessions.Request.Create(workflow: workflow, user: user, expiresAfter: expiresAfter, rateLimits: rateLimits, chatkitConfiguration: chatkitConfiguration)
                )
            }
        }

        public struct Threads: Sendable {
            let contract: OpenAI.API
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Chatkit.Threads.Request.ListQuery.Order? = nil,
                after: String? = nil,
                before: String? = nil,
                user: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ThreadListResource {
                try await self.contract.chatkit.threads.list(OpenAI.API.Chatkit.Threads.Request.ListQuery(limit: limit, order: order, after: after, before: before, user: user))
            }
        }

        public struct Session: Sendable {
            let contract: OpenAI.API
            let sessionId: String
            public func cancel() async throws(OpenAI.Failure) -> OpenAI.ChatSessionResource { try await self.contract.chatkit.sessions.cancel(sessionId: self.sessionId) }
        }

        public struct Thread: Sendable {
            let contract: OpenAI.API
            let threadId: String
            public var items: OpenAI.Path.Chatkit.Thread.Items { .init(contract: contract, threadId: threadId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.ThreadResource { try await self.contract.chatkit.threads.get(threadId: self.threadId) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedThreadResource { try await self.contract.chatkit.threads.delete(threadId: self.threadId) }

            public struct Items: Sendable {
                let contract: OpenAI.API
                let threadId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Chatkit.Threads.Items.Request.ListQuery.Order? = nil,
                    after: String? = nil,
                    before: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ThreadItemListResource {
                    try await self.contract.chatkit.threads.items.list(
                        threadId: self.threadId,
                        OpenAI.API.Chatkit.Threads.Items.Request.ListQuery(limit: limit, order: order, after: after, before: before)
                    )
                }
            }
        }
    }
}
