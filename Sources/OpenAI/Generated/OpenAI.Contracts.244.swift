import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Thread.Run {
    public struct Step: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
        package let runId: String
        package let stepId: String
    }
}

extension OpenAI.Path.Thread.Run {
    public func step(_ stepId: String) -> OpenAI.Path.Thread.Run.Step { .init(contract: contract, threadId: threadId, runId: runId, stepId: stepId) }
}

extension OpenAI.Path.Thread.Run.Step {
    public func get(include: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.RunStepObject {
        try await self.contract.threads.runs.steps.get(
            threadId: self.threadId,
            runId: self.runId,
            stepId: self.stepId,
            OpenAIContracts3.Threads.Runs.Steps.Request.GetThreadIdRunIdStepIdQuery(include: include)
        )
    }
}
