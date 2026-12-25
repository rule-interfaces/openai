extension OpenAI.Path {
    public struct Thread: Sendable {
        let contract: OpenAI.API
        let threadId: String
        public var runs: OpenAI.Path.Thread.Runs { .init(contract: contract, threadId: threadId) }
        public var messages: OpenAI.Path.Thread.Messages { .init(contract: contract, threadId: threadId) }
        public func run(_ runId: String) -> OpenAI.Path.Thread.Run { .init(contract: contract, threadId: threadId, runId: runId) }
        public func message(_ messageId: String) -> OpenAI.Path.Thread.Message { .init(contract: contract, threadId: threadId, messageId: messageId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.ThreadObject { try await self.contract.threads.get(threadId: self.threadId) }
        public func update(toolResources: OpenAI.API.Threads.Request.Update.ToolResources? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.ThreadObject {
            try await self.contract.threads.update(threadId: self.threadId, OpenAI.API.Threads.Request.Update(toolResources: toolResources, metadata: metadata))
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteThreadResponse { try await self.contract.threads.delete(threadId: self.threadId) }

        public struct Runs: Sendable {
            let contract: OpenAI.API
            let threadId: String
            public func get(
                limit: Int64? = nil,
                order: OpenAI.API.Threads.Runs.Request.GetThreadIdQueryQuery.Order? = nil,
                after: String? = nil,
                before: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ListRunsResponse {
                try await self.contract.threads.runs.get(threadId: self.threadId, OpenAI.API.Threads.Runs.Request.GetThreadIdQueryQuery(limit: limit, order: order, after: after, before: before))
            }
            public func create(_ query: OpenAI.API.Threads.Runs.Request.CreateThreadIdQuery, _ request: OpenAI.API.Threads.Runs.Request.CreateThreadId) async throws(OpenAI.Failure) -> OpenAI.RunObject
            { try await self.contract.threads.runs.create(threadId: self.threadId, query, request) }
        }

        public struct Messages: Sendable {
            let contract: OpenAI.API
            let threadId: String
            public func get(
                limit: Int64? = nil,
                order: OpenAI.API.Threads.Messages.Request.GetThreadIdQueryQuery.Order? = nil,
                after: String? = nil,
                before: String? = nil,
                runId: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ListMessagesResponse {
                try await self.contract.threads.messages.get(
                    threadId: self.threadId,
                    OpenAI.API.Threads.Messages.Request.GetThreadIdQueryQuery(limit: limit, order: order, after: after, before: before, runId: runId)
                )
            }
            public func create(
                role: OpenAI.API.Threads.Messages.Request.Create.Role,
                content: OpenAI.API.Threads.Messages.Request.Create.Content,
                attachments: [OpenAI.API.Threads.Messages.Request.Create.Attachments]? = nil,
                metadata: [String: String]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.MessageObject {
                try await self.contract.threads.messages.create(
                    threadId: self.threadId,
                    OpenAI.API.Threads.Messages.Request.Create(role: role, content: content, attachments: attachments, metadata: metadata)
                )
            }
        }

        public struct Run: Sendable {
            let contract: OpenAI.API
            let threadId: String
            let runId: String
            public var steps: OpenAI.Path.Thread.Run.Steps { .init(contract: contract, threadId: threadId, runId: runId) }
            public func step(_ stepId: String) -> OpenAI.Path.Thread.Run.Step { .init(contract: contract, threadId: threadId, runId: runId, stepId: stepId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.RunObject { try await self.contract.threads.runs.get(threadId: self.threadId, runId: self.runId) }
            public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.RunObject {
                try await self.contract.threads.runs.update(threadId: self.threadId, runId: self.runId, OpenAI.API.Threads.Runs.Request.Update(metadata: metadata))
            }
            public func cancel() async throws(OpenAI.Failure) -> OpenAI.RunObject { try await self.contract.threads.runs.cancel(threadId: self.threadId, runId: self.runId) }
            public func submitToolOutputs(toolOutputs: [OpenAI.API.Threads.Runs.Request.SubmitToolOutputs.ToolOutputs], stream: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.RunObject {
                try await self.contract.threads.runs.submitToolOutputs(
                    threadId: self.threadId,
                    runId: self.runId,
                    OpenAI.API.Threads.Runs.Request.SubmitToolOutputs(toolOutputs: toolOutputs, stream: stream)
                )
            }

            public struct Steps: Sendable {
                let contract: OpenAI.API
                let threadId: String
                let runId: String
                public func get(
                    limit: Int64? = nil,
                    order: OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.Order? = nil,
                    after: String? = nil,
                    before: String? = nil,
                    include: [String]? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ListRunStepsResponse {
                    try await self.contract.threads.runs.steps.get(
                        threadId: self.threadId,
                        runId: self.runId,
                        OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery(limit: limit, order: order, after: after, before: before, include: include)
                    )
                }
            }

            public struct Step: Sendable {
                let contract: OpenAI.API
                let threadId: String
                let runId: String
                let stepId: String
                public func get(include: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.RunStepObject {
                    try await self.contract.threads.runs.steps.get(
                        threadId: self.threadId,
                        runId: self.runId,
                        stepId: self.stepId,
                        OpenAI.API.Threads.Runs.Steps.Request.GetThreadIdRunIdStepIdQuery(include: include)
                    )
                }
            }
        }

        public struct Message: Sendable {
            let contract: OpenAI.API
            let threadId: String
            let messageId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.MessageObject { try await self.contract.threads.messages.get(threadId: self.threadId, messageId: self.messageId) }
            public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.MessageObject {
                try await self.contract.threads.messages.update(threadId: self.threadId, messageId: self.messageId, OpenAI.API.Threads.Messages.Request.Update(metadata: metadata))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteMessageResponse { try await self.contract.threads.messages.delete(threadId: self.threadId, messageId: self.messageId) }
        }
    }
}
