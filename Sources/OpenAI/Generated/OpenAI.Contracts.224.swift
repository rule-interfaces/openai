import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Eval.Run {
    public struct OutputItem: Sendable {
        package let contract: OpenAIContracts.API
        package let evalId: String
        package let runId: String
        package let outputItemId: String
    }
}

extension OpenAI.Path.Eval.Run {
    public func outputItem(_ outputItemId: String) -> OpenAI.Path.Eval.Run.OutputItem { .init(contract: contract, evalId: evalId, runId: runId, outputItemId: outputItemId) }
}

extension OpenAI.Path.Eval.Run.OutputItem {
    public func get() async throws(OpenAI.Failure) -> OpenAI.EvalRunOutputItem {
        try await self.contract.evals.runs.outputItems.get(evalId: self.evalId, runId: self.runId, outputItemId: self.outputItemId)
    }
}
