extension OpenAI.Path {
    public struct Chat: Sendable {
        let contract: OpenAI.API
        public var completions: OpenAI.Path.Chat.Completions { .init(contract: contract) }
        public func completion(_ completionId: String) -> OpenAI.Path.Chat.Completion { .init(contract: contract, completionId: completionId) }

        public struct Completions: Sendable {
            let contract: OpenAI.API
            public func list(
                model: String? = nil,
                metadata: [String: String]? = nil,
                after: String? = nil,
                limit: Int64? = nil,
                order: OpenAI.API.Chat.Completions.Request.ListQuery.Order? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionList {
                try await self.contract.chat.completions.list(OpenAI.API.Chat.Completions.Request.ListQuery(model: model, metadata: metadata, after: after, limit: limit, order: order))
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
                promptCacheRetention: OpenAI.API.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
                promptCacheOptions: OpenAI.PromptCacheOptionsParam? = nil,
                serviceTier: OpenAI.API.Chat.Completions.Request.Create.ServiceTier? = nil,
                modalities: [OpenAI.API.Chat.Completions.Request.Create.Modalities]? = nil,
                verbosity: OpenAI.API.Chat.Completions.Request.Create.Verbosity? = nil,
                reasoningEffort: OpenAI.API.Chat.Completions.Request.Create.ReasoningEffort? = nil,
                maxCompletionTokens: Int64? = nil,
                frequencyPenalty: Double? = nil,
                presencePenalty: Double? = nil,
                webSearchOptions: OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions? = nil,
                responseFormat: OpenAI.API.Chat.Completions.Request.Create.ResponseFormat? = nil,
                audio: OpenAI.API.Chat.Completions.Request.Create.Audio? = nil,
                store: Bool? = nil,
                moderation: OpenAI.ModerationParam? = nil,
                stream: Bool? = nil,
                stop: OpenAI.StopConfiguration? = nil,
                logitBias: [String: Int64]? = nil,
                logprobs: Bool? = nil,
                maxTokens: Int64? = nil,
                n: Int64? = nil,
                prediction: OpenAI.PredictionContent? = nil,
                seed: Int64? = nil,
                streamOptions: OpenAI.API.Chat.Completions.Request.Create.StreamOptions? = nil,
                tools: [OpenAI.API.Chat.Completions.Request.Create.Tools]? = nil,
                toolChoice: OpenAI.ChatCompletionToolChoiceOption? = nil,
                parallelToolCalls: Bool? = nil,
                functionCall: OpenAI.API.Chat.Completions.Request.Create.FunctionCall? = nil,
                functions: [OpenAI.ChatCompletionFunctions]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse {
                try await self.contract.chat.completions.create(
                    OpenAI.API.Chat.Completions.Request.Create(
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
                        stream: stream,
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

        public struct Completion: Sendable {
            let contract: OpenAI.API
            let completionId: String
            public var messages: OpenAI.Path.Chat.Completion.Messages { .init(contract: contract, completionId: completionId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse { try await self.contract.chat.completions.get(completionId: self.completionId) }
            public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse {
                try await self.contract.chat.completions.update(completionId: self.completionId, OpenAI.API.Chat.Completions.Request.Update(metadata: metadata))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.ChatCompletionDeleted { try await self.contract.chat.completions.delete(completionId: self.completionId) }

            public struct Messages: Sendable {
                let contract: OpenAI.API
                let completionId: String
                public func list(
                    after: String? = nil,
                    limit: Int64? = nil,
                    order: OpenAI.API.Chat.Completions.Messages.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionMessageList {
                    try await self.contract.chat.completions.messages.list(
                        completionId: self.completionId,
                        OpenAI.API.Chat.Completions.Messages.Request.ListQuery(after: after, limit: limit, order: order)
                    )
                }
            }
        }
    }
}
