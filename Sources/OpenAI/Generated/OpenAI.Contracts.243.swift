public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Thread.Run {
    public struct Steps: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
        package let runId: String
    }
}

extension OpenAI.Path.Thread.Run {
    public var steps: OpenAI.Path.Thread.Run.Steps { .init(contract: contract, threadId: threadId, runId: runId) }
}

extension OpenAI.Path.Thread.Run.Steps {
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        include: [String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListRunStepsResponse {
        try await self.contract.threads.runs.steps.get(
            threadId: self.threadId,
            runId: self.runId,
            OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdQueryQuery(limit: limit, order: order, after: after, before: before, include: include)
        )
    }
}
