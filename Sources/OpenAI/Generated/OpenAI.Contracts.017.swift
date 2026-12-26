public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Chat {
    public struct Completions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Chat {
    public var completions: OpenAI.Path.Chat.Completions { .init(contract: contract) }
}

extension OpenAI.Path.Chat.Completions {
    public func list(
        model: String? = nil,
        metadata: [String: String]? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: OpenAIContracts2.Chat.Completions.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionList {
        try await self.contract.chat.completions.list(OpenAIContracts2.Chat.Completions.Request.ListQuery(model: model, metadata: metadata, after: after, limit: limit, order: order))
    }

    public func create(
        messages: [OpenAI.ChatCompletionRequestMessage],
        model: OpenAI.ModelIdsShared,
        metadata: [String: String]? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: OpenAIContracts2.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
        promptCacheOptions: OpenAI.PromptCacheOptionsParam? = nil,
        serviceTier: OpenAIContracts2.Chat.Completions.Request.Create.ServiceTier? = nil,
        modalities: [OpenAIContracts2.Chat.Completions.Request.Create.Modalities]? = nil,
        verbosity: OpenAIContracts2.Chat.Completions.Request.Create.Verbosity? = nil,
        reasoningEffort: OpenAIContracts2.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        maxCompletionTokens: Int64? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        webSearchOptions: OpenAIContracts2.Chat.Completions.Request.Create.WebSearchOptions? = nil,
        responseFormat: OpenAIContracts2.Chat.Completions.Request.Create.ResponseFormat? = nil,
        audio: OpenAIContracts2.Chat.Completions.Request.Create.Audio? = nil,
        store: Bool? = nil,
        moderation: OpenAI.ModerationParam? = nil,
        stop: OpenAI.StopConfiguration? = nil,
        logitBias: [String: Int64]? = nil,
        logprobs: Bool? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        prediction: OpenAI.PredictionContent? = nil,
        seed: Int64? = nil,
        streamOptions: OpenAIContracts2.Chat.Completions.Request.Create.StreamOptions? = nil,
        tools: [OpenAIContracts2.Chat.Completions.Request.Create.Tools]? = nil,
        toolChoice: OpenAI.ChatCompletionToolChoiceOption? = nil,
        parallelToolCalls: Bool? = nil,
        functionCall: OpenAIContracts2.Chat.Completions.Request.Create.FunctionCall? = nil,
        functions: [OpenAI.ChatCompletionFunctions]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse {
        try await self.contract.chat.completions.create(
            OpenAIContracts2.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                promptCacheOptions: promptCacheOptions,
                serviceTier: serviceTier,
                modalities: modalities,
                verbosity: verbosity,
                reasoningEffort: reasoningEffort,
                maxCompletionTokens: maxCompletionTokens,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                webSearchOptions: webSearchOptions,
                responseFormat: responseFormat,
                audio: audio,
                store: store,
                moderation: moderation,
                stop: stop,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                prediction: prediction,
                seed: seed,
                streamOptions: streamOptions,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                functionCall: functionCall,
                functions: functions
            )
        )
    }

    public func createStream(
        messages: [OpenAI.ChatCompletionRequestMessage],
        model: OpenAI.ModelIdsShared,
        metadata: [String: String]? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: OpenAIContracts2.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
        promptCacheOptions: OpenAI.PromptCacheOptionsParam? = nil,
        serviceTier: OpenAIContracts2.Chat.Completions.Request.Create.ServiceTier? = nil,
        modalities: [OpenAIContracts2.Chat.Completions.Request.Create.Modalities]? = nil,
        verbosity: OpenAIContracts2.Chat.Completions.Request.Create.Verbosity? = nil,
        reasoningEffort: OpenAIContracts2.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        maxCompletionTokens: Int64? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        webSearchOptions: OpenAIContracts2.Chat.Completions.Request.Create.WebSearchOptions? = nil,
        responseFormat: OpenAIContracts2.Chat.Completions.Request.Create.ResponseFormat? = nil,
        audio: OpenAIContracts2.Chat.Completions.Request.Create.Audio? = nil,
        store: Bool? = nil,
        moderation: OpenAI.ModerationParam? = nil,
        stop: OpenAI.StopConfiguration? = nil,
        logitBias: [String: Int64]? = nil,
        logprobs: Bool? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        prediction: OpenAI.PredictionContent? = nil,
        seed: Int64? = nil,
        streamOptions: OpenAIContracts2.Chat.Completions.Request.Create.StreamOptions? = nil,
        tools: [OpenAIContracts2.Chat.Completions.Request.Create.Tools]? = nil,
        toolChoice: OpenAI.ChatCompletionToolChoiceOption? = nil,
        parallelToolCalls: Bool? = nil,
        functionCall: OpenAIContracts2.Chat.Completions.Request.Create.FunctionCall? = nil,
        functions: [OpenAI.ChatCompletionFunctions]? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.CreateChatCompletionStreamResponse, OpenAI.Failure> {
        try await self.contract.chat.completions.createStream(
            OpenAIContracts2.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                promptCacheOptions: promptCacheOptions,
                serviceTier: serviceTier,
                modalities: modalities,
                verbosity: verbosity,
                reasoningEffort: reasoningEffort,
                maxCompletionTokens: maxCompletionTokens,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                webSearchOptions: webSearchOptions,
                responseFormat: responseFormat,
                audio: audio,
                store: store,
                moderation: moderation,
                stop: stop,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                prediction: prediction,
                seed: seed,
                streamOptions: streamOptions,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                functionCall: functionCall,
                functions: functions
            )
        )
    }
}
