public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Thread {
    public struct Runs: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
    }
}

extension OpenAI.Path.Thread {
    public var runs: OpenAI.Path.Thread.Runs { .init(contract: contract, threadId: threadId) }
}

extension OpenAI.Path.Thread.Runs {
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListRunsResponse {
        try await self.contract.threads.runs.get(threadId: self.threadId, OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery(limit: limit, order: order, after: after, before: before))
    }

    public func create(
        _ query: OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery,
        _ request: OpenAIContracts3.Threads.Runs.Request.CreateThreadId
    ) async throws(OpenAI.Failure) -> OpenAI.RunObject {
        try await self.contract.threads.runs.create(threadId: self.threadId, query, request)
    }

    public func createStream(
        _ query: OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery,
        _ request: OpenAIContracts3.Threads.Runs.Request.CreateThreadId
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.AssistantStreamEvent, OpenAI.Failure> {
        try await self.contract.threads.runs.createStream(threadId: self.threadId, query, request)
    }
}
