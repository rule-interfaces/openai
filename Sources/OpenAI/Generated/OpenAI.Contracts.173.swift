extension OpenAI.Path {
    public struct Assistants: Sendable {
        let contract: OpenAI.API
        public func get(
            limit: Int64? = nil,
            order: OpenAI.API.Assistants.Request.GetQueryQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.ListAssistantsResponse {
            try await self.contract.assistants.get(OpenAI.API.Assistants.Request.GetQueryQuery(limit: limit, order: order, after: after, before: before))
        }
        public func create(
            model: OpenAI.API.Assistants.Request.Create.Model,
            name: String? = nil,
            description: String? = nil,
            instructions: String? = nil,
            reasoningEffort: OpenAI.API.Assistants.Request.Create.ReasoningEffort? = nil,
            tools: [OpenAI.API.Assistants.Request.Create.Tools]? = nil,
            toolResources: OpenAI.API.Assistants.Request.Create.ToolResources? = nil,
            metadata: [String: String]? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.AssistantObject {
            try await self.contract.assistants.create(
                OpenAI.API.Assistants.Request.Create(
                    model: model,
                    name: name,
                    description: description,
                    instructions: instructions,
                    reasoningEffort: reasoningEffort,
                    tools: tools,
                    toolResources: toolResources,
                    metadata: metadata,
                    temperature: temperature,
                    topP: topP,
                    responseFormat: responseFormat
                )
            )
        }
    }
}
