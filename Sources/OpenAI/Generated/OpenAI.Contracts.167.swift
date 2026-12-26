public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct Decisions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var decisions: OpenAI.Path.Decisions { .init(contract: contract) }
}

extension OpenAI.Path.Decisions {
    public func create(
        model: String,
        input: OpenAI.DecisionInput,
        questions: [OpenAI.QuestionParam],
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheOptions: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.DecisionResponse {
        try await self.contract.decisions.create(
            OpenAIContracts4.Decisions.Request.Create(
                model: model,
                input: input,
                questions: questions,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheOptions: promptCacheOptions
            )
        )
    }
}
