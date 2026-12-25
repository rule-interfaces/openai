extension OpenAI.Path {
    public struct Assistant: Sendable {
        let contract: OpenAI.API
        let assistantId: String
        public func get() async throws(OpenAI.Failure) -> OpenAI.AssistantObject { try await self.contract.assistants.get(assistantId: self.assistantId) }
        public func update(
            model: OpenAI.API.Assistants.Request.Update.Model? = nil,
            reasoningEffort: OpenAI.API.Assistants.Request.Update.ReasoningEffort? = nil,
            name: String? = nil,
            description: String? = nil,
            instructions: String? = nil,
            tools: [OpenAI.API.Assistants.Request.Update.Tools]? = nil,
            toolResources: OpenAI.API.Assistants.Request.Update.ToolResources? = nil,
            metadata: [String: String]? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.AssistantObject {
            try await self.contract.assistants.update(
                assistantId: self.assistantId,
                OpenAI.API.Assistants.Request.Update(
                    model: model,
                    reasoningEffort: reasoningEffort,
                    name: name,
                    description: description,
                    instructions: instructions,
                    tools: tools,
                    toolResources: toolResources,
                    metadata: metadata,
                    temperature: temperature,
                    topP: topP,
                    responseFormat: responseFormat
                )
            )
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteAssistantResponse { try await self.contract.assistants.delete(assistantId: self.assistantId) }
    }
}
