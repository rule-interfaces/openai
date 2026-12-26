public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct Assistant: Sendable {
        package let contract: OpenAIContracts.API
        package let assistantId: String
    }
}

extension OpenAI.Path {
    public func assistant(_ assistantId: String) -> OpenAI.Path.Assistant { .init(contract: contract, assistantId: assistantId) }
}

extension OpenAI.Path.Assistant {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AssistantObject { try await self.contract.assistants.get(assistantId: self.assistantId) }

    public func update(
        model: OpenAIContracts2.Assistants.Request.Update.Model? = nil,
        reasoningEffort: OpenAIContracts2.Assistants.Request.Update.ReasoningEffort? = nil,
        name: String? = nil,
        description: String? = nil,
        instructions: String? = nil,
        tools: [OpenAIContracts2.Assistants.Request.Update.Tools]? = nil,
        toolResources: OpenAIContracts2.Assistants.Request.Update.ToolResources? = nil,
        metadata: [String: String]? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.AssistantObject {
        try await self.contract.assistants.update(
            assistantId: self.assistantId,
            OpenAIContracts2.Assistants.Request.Update(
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
