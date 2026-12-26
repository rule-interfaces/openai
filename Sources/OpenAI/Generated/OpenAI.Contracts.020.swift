public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct Completions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var completions: OpenAI.Path.Completions { .init(contract: contract) }
}

extension OpenAI.Path.Completions {
    public func create(
        model: OpenAIContracts2.Completions.Request.Create.Model,
        prompt: OpenAIContracts2.Completions.Request.Create.Prompt? = nil,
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
        streamOptions: OpenAIContracts2.Completions.Request.Create.StreamOptions? = nil,
        suffix: String? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.CreateCompletionResponse {
        try await self.contract.completions.create(
            OpenAIContracts2.Completions.Request.Create(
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
                streamOptions: streamOptions,
                suffix: suffix,
                temperature: temperature,
                topP: topP,
                user: user
            )
        )
    }

    public func createStream(
        model: OpenAIContracts2.Completions.Request.Create.Model,
        prompt: OpenAIContracts2.Completions.Request.Create.Prompt? = nil,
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
        streamOptions: OpenAIContracts2.Completions.Request.Create.StreamOptions? = nil,
        suffix: String? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.CreateCompletionResponse, OpenAI.Failure> {
        try await self.contract.completions.createStream(
            OpenAIContracts2.Completions.Request.Create(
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
                streamOptions: streamOptions,
                suffix: suffix,
                temperature: temperature,
                topP: topP,
                user: user
            )
        )
    }
}
