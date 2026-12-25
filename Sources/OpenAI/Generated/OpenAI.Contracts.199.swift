extension OpenAI.Path {
    public struct Decisions: Sendable {
        let contract: OpenAI.API
        public func create(
            model: String,
            input: OpenAI.DecisionInput,
            questions: [OpenAI.QuestionParam],
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheOptions: OpenAI.API.Decisions.Request.Create.PromptCacheOptions? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.DecisionResponse {
            try await self.contract.decisions.create(
                OpenAI.API.Decisions.Request.Create(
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
}
