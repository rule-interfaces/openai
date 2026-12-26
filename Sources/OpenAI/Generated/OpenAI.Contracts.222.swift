public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Eval {
    public struct Run: Sendable {
        package let contract: OpenAIContracts.API
        package let evalId: String
        package let runId: String
    }
}

extension OpenAI.Path.Eval {
    public func run(_ runId: String) -> OpenAI.Path.Eval.Run { .init(contract: contract, evalId: evalId, runId: runId) }
}

extension OpenAI.Path.Eval.Run {
    public func get() async throws(OpenAI.Failure) -> OpenAI.EvalRun { try await self.contract.evals.runs.get(evalId: self.evalId, runId: self.runId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAIContracts3.Evals.Runs.Reply.Delete { try await self.contract.evals.runs.delete(evalId: self.evalId, runId: self.runId) }

    public func cancel() async throws(OpenAI.Failure) -> OpenAI.EvalRun { try await self.contract.evals.runs.cancel(evalId: self.evalId, runId: self.runId) }
}
