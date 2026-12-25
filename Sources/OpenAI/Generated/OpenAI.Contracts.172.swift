extension OpenAI.Path {
    public struct Responses: Sendable {
        let contract: OpenAI.API
        public var compact: OpenAI.Path.Responses.Compact { .init(contract: contract) }
        public var inputTokens: OpenAI.Path.Responses.InputTokens { .init(contract: contract) }
        public func createBeta(_ headers: OpenAI.API.Responses.Request.CreateBetaHeaders, _ request: OpenAI.API.Responses.Request.CreateBeta) async throws(OpenAI.Failure) -> OpenAI.BetaResponse {
            try await self.contract.responses.createBeta(headers, request)
        }
        public func create(
            metadata: [String: String]? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAI.API.Responses.Request.Create.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: OpenAI.ModelIdsResponses? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: OpenAI.ResponseTextParam? = nil,
            tools: [OpenAI.Tool]? = nil,
            toolChoice: OpenAI.ToolChoiceParam? = nil,
            prompt: OpenAI.API.Responses.Request.Create.Prompt? = nil,
            backgroundOptions: OpenAI.BackgroundOptionsParam? = nil,
            accessPrograms: OpenAI.AccessProgramsParam? = nil,
            storageRouting: OpenAI.StorageRoutingParam? = nil,
            image: OpenAI.ImageOptionsParam? = nil,
            promptCacheOptions: OpenAI.ResponsePromptCacheOptionsParam? = nil,
            serviceTier: OpenAI.API.Responses.Request.Create.ServiceTier? = nil,
            truncation: OpenAI.API.Responses.Request.Create.Truncation? = nil,
            reasoning: OpenAI.Reasoning? = nil,
            include: [OpenAI.API.Responses.Request.Create.Include]? = nil,
            parallelToolCalls: Bool? = nil,
            store: Bool? = nil,
            instructions: String? = nil,
            moderation: OpenAI.ModerationParam? = nil,
            stream: Bool? = nil,
            streamOptions: OpenAI.API.Responses.Request.Create.StreamOptions? = nil,
            conversation: OpenAI.ConversationParam? = nil,
            contextManagement: [OpenAI.ContextManagementParam]? = nil,
            maxOutputTokens: Int64? = nil,
            input: OpenAI.InputParam? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.Response {
            try await self.contract.responses.create(
                OpenAI.API.Responses.Request.Create(
                    metadata: metadata,
                    topLogprobs: topLogprobs,
                    temperature: temperature,
                    topP: topP,
                    user: user,
                    safetyIdentifier: safetyIdentifier,
                    promptCacheKey: promptCacheKey,
                    promptCacheRetention: promptCacheRetention,
                    previousResponseId: previousResponseId,
                    model: model,
                    background: background,
                    maxToolCalls: maxToolCalls,
                    text: text,
                    tools: tools,
                    toolChoice: toolChoice,
                    prompt: prompt,
                    backgroundOptions: backgroundOptions,
                    accessPrograms: accessPrograms,
                    storageRouting: storageRouting,
                    image: image,
                    promptCacheOptions: promptCacheOptions,
                    serviceTier: serviceTier,
                    truncation: truncation,
                    reasoning: reasoning,
                    include: include,
                    parallelToolCalls: parallelToolCalls,
                    store: store,
                    instructions: instructions,
                    moderation: moderation,
                    stream: stream,
                    streamOptions: streamOptions,
                    conversation: conversation,
                    contextManagement: contextManagement,
                    maxOutputTokens: maxOutputTokens,
                    input: input
                )
            )
        }

        public struct Compact: Sendable {
            let contract: OpenAI.API
            public func createBeta(
                _ headers: OpenAI.API.Responses.Compact.Request.CreateBetaHeaders,
                _ request: OpenAI.API.Responses.Compact.Request.CreateBeta
            ) async throws(OpenAI.Failure) -> OpenAI.BetaCompactResource { try await self.contract.responses.compact.createBeta(headers, request) }
            public func create(
                model: OpenAI.ModelIdsCompaction? = nil,
                input: OpenAI.InputParam? = nil,
                previousResponseId: String? = nil,
                instructions: String? = nil,
                safetyIdentifier: String? = nil,
                tools: [OpenAI.Tool]? = nil,
                reasoning: OpenAI.Reasoning? = nil,
                image: OpenAI.ImageOptionsParam? = nil,
                promptCacheKey: String? = nil,
                promptCacheRetention: OpenAI.API.Responses.Compact.Request.Create.PromptCacheRetention? = nil,
                promptCacheOptions: OpenAI.PromptCacheOptionsParam? = nil,
                serviceTier: OpenAI.API.Responses.Compact.Request.Create.ServiceTier? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.CompactResource {
                try await self.contract.responses.compact.create(
                    OpenAI.API.Responses.Compact.Request.Create(
                        model: model,
                        input: input,
                        previousResponseId: previousResponseId,
                        instructions: instructions,
                        safetyIdentifier: safetyIdentifier,
                        tools: tools,
                        reasoning: reasoning,
                        image: image,
                        promptCacheKey: promptCacheKey,
                        promptCacheRetention: promptCacheRetention,
                        promptCacheOptions: promptCacheOptions,
                        serviceTier: serviceTier
                    )
                )
            }
        }

        public struct InputTokens: Sendable {
            let contract: OpenAI.API
            public func createBeta(
                _ headers: OpenAI.API.Responses.InputTokens.Request.CreateBetaHeaders,
                _ request: OpenAI.API.Responses.InputTokens.Request.CreateBeta
            ) async throws(OpenAI.Failure) -> OpenAI.BetaTokenCountsResource { try await self.contract.responses.inputTokens.createBeta(headers, request) }
            public func create(
                model: String? = nil,
                accessPrograms: OpenAI.TokenCountAccessProgramsParam? = nil,
                input: OpenAI.API.Responses.InputTokens.Request.Create.Input? = nil,
                previousResponseId: String? = nil,
                tools: [OpenAI.ResponseContextTool]? = nil,
                text: OpenAI.ResponseTextParam? = nil,
                reasoning: OpenAI.Reasoning? = nil,
                truncation: OpenAI.API.Responses.InputTokens.Request.Create.Truncation? = nil,
                instructions: String? = nil,
                personality: OpenAI.PersonalityEnum? = nil,
                conversation: OpenAI.ConversationParam? = nil,
                toolChoice: OpenAI.ToolChoiceParam? = nil,
                parallelToolCalls: Bool? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.TokenCountsResource {
                try await self.contract.responses.inputTokens.create(
                    OpenAI.API.Responses.InputTokens.Request.Create(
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
    }
}
