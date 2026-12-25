extension OpenAI.Path {
    public struct Completions: Sendable {
        let contract: OpenAI.API
        public func create(
            model: OpenAI.API.Completions.Request.Create.Model,
            prompt: OpenAI.API.Completions.Request.Create.Prompt? = nil,
            bestOf: Int64? = nil,
            echo: Bool? = nil,
            frequencyPenalty: Double? = nil,
            logitBias: [String: Int64]? = nil,
            logprobs: Int64? = nil,
            maxTokens: Int64? = nil,
            n: Int64? = nil,
            presencePenalty: Double? = nil,
            seed: Int64? = nil,
            stop: OpenAI.StopConfiguration? = nil,
            stream: Bool? = nil,
            streamOptions: OpenAI.API.Completions.Request.Create.StreamOptions? = nil,
            suffix: String? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.CreateCompletionResponse {
            try await self.contract.completions.create(
                OpenAI.API.Completions.Request.Create(
                    model: model,
                    prompt: prompt,
                    bestOf: bestOf,
                    echo: echo,
                    frequencyPenalty: frequencyPenalty,
                    logitBias: logitBias,
                    logprobs: logprobs,
                    maxTokens: maxTokens,
                    n: n,
                    presencePenalty: presencePenalty,
                    seed: seed,
                    stop: stop,
                    stream: stream,
                    streamOptions: streamOptions,
                    suffix: suffix,
                    temperature: temperature,
                    topP: topP,
                    user: user
                )
            )
        }
    }
}
