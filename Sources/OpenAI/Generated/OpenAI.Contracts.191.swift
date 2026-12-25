extension OpenAI.Path {
    public struct Threads: Sendable {
        let contract: OpenAI.API
        public var runs: OpenAI.Path.Threads.Runs { .init(contract: contract) }
        public func create(
            messages: [OpenAI.CreateMessageRequest]? = nil,
            toolResources: OpenAI.API.Threads.Request.Create.ToolResources? = nil,
            metadata: [String: String]? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.ThreadObject {
            try await self.contract.threads.create(OpenAI.API.Threads.Request.Create(messages: messages, toolResources: toolResources, metadata: metadata))
        }

        public struct Runs: Sendable {
            let contract: OpenAI.API
            public func create(
                assistantId: String,
                thread: OpenAI.CreateThreadRequest? = nil,
                model: OpenAI.API.Threads.Runs.Request.CreateRequest.Model? = nil,
                instructions: String? = nil,
                tools: [OpenAI.API.Threads.Runs.Request.CreateRequest.Tools]? = nil,
                toolResources: OpenAI.API.Threads.Runs.Request.CreateRequest.ToolResources? = nil,
                metadata: [String: String]? = nil,
                temperature: Double? = nil,
                topP: Double? = nil,
                stream: Bool? = nil,
                maxPromptTokens: Int64? = nil,
                maxCompletionTokens: Int64? = nil,
                truncationStrategy: OpenAI.API.Threads.Runs.Request.CreateRequest.TruncationStrategy? = nil,
                toolChoice: OpenAI.API.Threads.Runs.Request.CreateRequest.ToolChoice? = nil,
                parallelToolCalls: Bool? = nil,
                responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.RunObject {
                try await self.contract.threads.runs.create(
                    OpenAI.API.Threads.Runs.Request.CreateRequest(
                        assistantId: assistantId,
                        thread: thread,
                        model: model,
                        instructions: instructions,
                        tools: tools,
                        toolResources: toolResources,
                        metadata: metadata,
                        temperature: temperature,
                        topP: topP,
                        stream: stream,
                        maxPromptTokens: maxPromptTokens,
                        maxCompletionTokens: maxCompletionTokens,
                        truncationStrategy: truncationStrategy,
                        toolChoice: toolChoice,
                        parallelToolCalls: parallelToolCalls,
                        responseFormat: responseFormat
                    )
                )
            }
        }
    }
}
