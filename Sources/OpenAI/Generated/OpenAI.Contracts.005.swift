public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Responses {
    public struct InputTokens: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Responses {
    public var inputTokens: OpenAI.Path.Responses.InputTokens { .init(contract: contract) }
}

extension OpenAI.Path.Responses.InputTokens {
    public func createBeta(
        _ headers: OpenAIContracts2.Responses.InputTokens.Request.CreateBetaHeaders,
        _ request: OpenAIContracts2.Responses.InputTokens.Request.CreateBeta
    ) async throws(OpenAI.Failure) -> OpenAI.BetaTokenCountsResource {
        try await self.contract.responses.inputTokens.createBeta(headers, request)
    }

    public func create(
        model: String? = nil,
        accessPrograms: OpenAI.TokenCountAccessProgramsParam? = nil,
        input: OpenAIContracts2.Responses.InputTokens.Request.Create.Input? = nil,
        previousResponseId: String? = nil,
        tools: [OpenAI.ResponseContextTool]? = nil,
        text: OpenAI.ResponseTextParam? = nil,
        reasoning: OpenAI.Reasoning? = nil,
        truncation: OpenAIContracts2.Responses.InputTokens.Request.Create.Truncation? = nil,
        instructions: String? = nil,
        personality: OpenAI.PersonalityEnum? = nil,
        conversation: OpenAI.ConversationParam? = nil,
        toolChoice: OpenAI.ToolChoiceParam? = nil,
        parallelToolCalls: Bool? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.TokenCountsResource {
        try await self.contract.responses.inputTokens.create(
            OpenAIContracts2.Responses.InputTokens.Request.Create(
                model: model,
                accessPrograms: accessPrograms,
                input: input,
                previousResponseId: previousResponseId,
                tools: tools,
                text: text,
                reasoning: reasoning,
                truncation: truncation,
                instructions: instructions,
                personality: personality,
                conversation: conversation,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls
            )
        )
    }
}
