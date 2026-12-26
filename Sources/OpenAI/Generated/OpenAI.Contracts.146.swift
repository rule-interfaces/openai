public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Threads {
    public struct Runs: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Threads {
    public var runs: OpenAI.Path.Threads.Runs { .init(contract: contract) }
}

extension OpenAI.Path.Threads.Runs {
    public func create(
        assistantId: String,
        thread: OpenAI.CreateThreadRequest? = nil,
        model: OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model? = nil,
        instructions: String? = nil,
        tools: [OpenAIContracts3.Threads.Runs.Request.CreateRequest.Tools]? = nil,
        toolResources: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources? = nil,
        metadata: [String: String]? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        maxPromptTokens: Int64? = nil,
        maxCompletionTokens: Int64? = nil,
        truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy? = nil,
        toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice? = nil,
        parallelToolCalls: Bool? = nil,
        responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RunObject {
        try await self.contract.threads.runs.create(
            OpenAIContracts3.Threads.Runs.Request.CreateRequest(
                assistantId: assistantId,
                thread: thread,
                model: model,
                instructions: instructions,
                tools: tools,
                toolResources: toolResources,
                metadata: metadata,
                temperature: temperature,
                topP: topP,
                maxPromptTokens: maxPromptTokens,
                maxCompletionTokens: maxCompletionTokens,
                truncationStrategy: truncationStrategy,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                responseFormat: responseFormat
            )
        )
    }

    public func createStream(
        assistantId: String,
        thread: OpenAI.CreateThreadRequest? = nil,
        model: OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model? = nil,
        instructions: String? = nil,
        tools: [OpenAIContracts3.Threads.Runs.Request.CreateRequest.Tools]? = nil,
        toolResources: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources? = nil,
        metadata: [String: String]? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        maxPromptTokens: Int64? = nil,
        maxCompletionTokens: Int64? = nil,
        truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy? = nil,
        toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice? = nil,
        parallelToolCalls: Bool? = nil,
        responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.AssistantStreamEvent, OpenAI.Failure> {
        try await self.contract.threads.runs.createStream(
            OpenAIContracts3.Threads.Runs.Request.CreateRequest(
                assistantId: assistantId,
                thread: thread,
                model: model,
                instructions: instructions,
                tools: tools,
                toolResources: toolResources,
                metadata: metadata,
                temperature: temperature,
                topP: topP,
                maxPromptTokens: maxPromptTokens,
                maxCompletionTokens: maxCompletionTokens,
                truncationStrategy: truncationStrategy,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                responseFormat: responseFormat
            )
        )
    }
}
