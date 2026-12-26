public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct Assistants: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var assistants: OpenAI.Path.Assistants { .init(contract: contract) }
}

extension OpenAI.Path.Assistants {
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts2.Assistants.Request.GetQueryQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListAssistantsResponse {
        try await self.contract.assistants.get(OpenAIContracts2.Assistants.Request.GetQueryQuery(limit: limit, order: order, after: after, before: before))
    }

    public func create(
        model: OpenAIContracts2.Assistants.Request.Create.Model,
        name: String? = nil,
        description: String? = nil,
        instructions: String? = nil,
        reasoningEffort: OpenAIContracts2.Assistants.Request.Create.ReasoningEffort? = nil,
        tools: [OpenAIContracts2.Assistants.Request.Create.Tools]? = nil,
        toolResources: OpenAIContracts2.Assistants.Request.Create.ToolResources? = nil,
        metadata: [String: String]? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.AssistantObject {
        try await self.contract.assistants.create(
            OpenAIContracts2.Assistants.Request.Create(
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
