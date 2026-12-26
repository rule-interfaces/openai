public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct Responses: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var responses: OpenAI.Path.Responses { .init(contract: contract) }
}

extension OpenAI.Path.Responses {
    public func createBeta(
        _ headers: OpenAIContracts2.Responses.Request.CreateBetaHeaders,
        _ request: OpenAIContracts2.Responses.Request.CreateBeta
    ) async throws(OpenAI.Failure) -> OpenAI.BetaResponse {
        try await self.contract.responses.createBeta(headers, request)
    }

    public func createBetaStream(
        _ headers: OpenAIContracts2.Responses.Request.CreateBetaHeaders,
        _ request: OpenAIContracts2.Responses.Request.CreateBeta
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.BetaResponseStreamEvent, OpenAI.Failure> {
        try await self.contract.responses.createBetaStream(headers, request)
    }

    public func create(
        metadata: [String: String]? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: OpenAIContracts2.Responses.Request.Create.PromptCacheRetention? = nil,
        previousResponseId: String? = nil,
        model: OpenAI.ModelIdsResponses? = nil,
        background: Bool? = nil,
        maxToolCalls: Int64? = nil,
        text: OpenAI.ResponseTextParam? = nil,
        tools: [OpenAI.Tool]? = nil,
        toolChoice: OpenAI.ToolChoiceParam? = nil,
        prompt: OpenAIContracts2.Responses.Request.Create.Prompt? = nil,
        backgroundOptions: OpenAI.BackgroundOptionsParam? = nil,
        accessPrograms: OpenAI.AccessProgramsParam? = nil,
        storageRouting: OpenAI.StorageRoutingParam? = nil,
        image: OpenAI.ImageOptionsParam? = nil,
        promptCacheOptions: OpenAI.ResponsePromptCacheOptionsParam? = nil,
        serviceTier: OpenAIContracts2.Responses.Request.Create.ServiceTier? = nil,
        truncation: OpenAIContracts2.Responses.Request.Create.Truncation? = nil,
        reasoning: OpenAI.Reasoning? = nil,
        include: [OpenAIContracts2.Responses.Request.Create.Include]? = nil,
        parallelToolCalls: Bool? = nil,
        store: Bool? = nil,
        instructions: String? = nil,
        moderation: OpenAI.ModerationParam? = nil,
        streamOptions: OpenAIContracts2.Responses.Request.Create.StreamOptions? = nil,
        conversation: OpenAI.ConversationParam? = nil,
        contextManagement: [OpenAI.ContextManagementParam]? = nil,
        maxOutputTokens: Int64? = nil,
        input: OpenAI.InputParam? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Response {
        try await self.contract.responses.create(
            OpenAIContracts2.Responses.Request.Create(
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
                streamOptions: streamOptions,
                conversation: conversation,
                contextManagement: contextManagement,
                maxOutputTokens: maxOutputTokens,
                input: input
            )
        )
    }

    public func createStream(
        metadata: [String: String]? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: OpenAIContracts2.Responses.Request.Create.PromptCacheRetention? = nil,
        previousResponseId: String? = nil,
        model: OpenAI.ModelIdsResponses? = nil,
        background: Bool? = nil,
        maxToolCalls: Int64? = nil,
        text: OpenAI.ResponseTextParam? = nil,
        tools: [OpenAI.Tool]? = nil,
        toolChoice: OpenAI.ToolChoiceParam? = nil,
        prompt: OpenAIContracts2.Responses.Request.Create.Prompt? = nil,
        backgroundOptions: OpenAI.BackgroundOptionsParam? = nil,
        accessPrograms: OpenAI.AccessProgramsParam? = nil,
        storageRouting: OpenAI.StorageRoutingParam? = nil,
        image: OpenAI.ImageOptionsParam? = nil,
        promptCacheOptions: OpenAI.ResponsePromptCacheOptionsParam? = nil,
        serviceTier: OpenAIContracts2.Responses.Request.Create.ServiceTier? = nil,
        truncation: OpenAIContracts2.Responses.Request.Create.Truncation? = nil,
        reasoning: OpenAI.Reasoning? = nil,
        include: [OpenAIContracts2.Responses.Request.Create.Include]? = nil,
        parallelToolCalls: Bool? = nil,
        store: Bool? = nil,
        instructions: String? = nil,
        moderation: OpenAI.ModerationParam? = nil,
        streamOptions: OpenAIContracts2.Responses.Request.Create.StreamOptions? = nil,
        conversation: OpenAI.ConversationParam? = nil,
        contextManagement: [OpenAI.ContextManagementParam]? = nil,
        maxOutputTokens: Int64? = nil,
        input: OpenAI.InputParam? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.ResponseStreamEvent, OpenAI.Failure> {
        try await self.contract.responses.createStream(
            OpenAIContracts2.Responses.Request.Create(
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
                streamOptions: streamOptions,
                conversation: conversation,
                contextManagement: contextManagement,
                maxOutputTokens: maxOutputTokens,
                input: input
            )
        )
    }
}
