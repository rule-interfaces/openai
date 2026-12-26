public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Thread {
    public struct Run: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
        package let runId: String
    }
}

extension OpenAI.Path.Thread {
    public func run(_ runId: String) -> OpenAI.Path.Thread.Run { .init(contract: contract, threadId: threadId, runId: runId) }
}

extension OpenAI.Path.Thread.Run {
    public func get() async throws(OpenAI.Failure) -> OpenAI.RunObject { try await self.contract.threads.runs.get(threadId: self.threadId, runId: self.runId) }

    public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.RunObject {
        try await self.contract.threads.runs.update(threadId: self.threadId, runId: self.runId, OpenAIContracts3.Threads.Runs.Request.Update(metadata: metadata))
    }

    public func cancel() async throws(OpenAI.Failure) -> OpenAI.RunObject { try await self.contract.threads.runs.cancel(threadId: self.threadId, runId: self.runId) }

    public func submitToolOutputs(toolOutputs: [OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs.ToolOutputs]) async throws(OpenAI.Failure) -> OpenAI.RunObject {
        try await self.contract.threads.runs.submitToolOutputs(threadId: self.threadId, runId: self.runId, OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs(toolOutputs: toolOutputs))
    }

    public func submitToolOutputsStream(
        toolOutputs: [OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs.ToolOutputs]
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.AssistantStreamEvent, OpenAI.Failure> {
        try await self.contract.threads.runs.submitToolOutputsStream(threadId: self.threadId, runId: self.runId, OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs(toolOutputs: toolOutputs))
    }
}
