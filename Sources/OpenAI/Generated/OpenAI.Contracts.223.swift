public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Eval.Run {
    public struct OutputItems: Sendable {
        package let contract: OpenAIContracts.API
        package let evalId: String
        package let runId: String
    }
}

extension OpenAI.Path.Eval.Run {
    public var outputItems: OpenAI.Path.Eval.Run.OutputItems { .init(contract: contract, evalId: evalId, runId: runId) }
}

extension OpenAI.Path.Eval.Run.OutputItems {
    public func list(
        after: String? = nil,
        limit: Int64? = nil,
        status: OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Status? = nil,
        order: OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.EvalRunOutputItemList {
        try await self.contract.evals.runs.outputItems.list(
            evalId: self.evalId,
            runId: self.runId,
            OpenAIContracts3.Evals.Runs.OutputItems.Request.ListQuery(after: after, limit: limit, status: status, order: order)
        )
    }
}
