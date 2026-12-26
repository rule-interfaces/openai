public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Eval {
    public struct Runs: Sendable {
        package let contract: OpenAIContracts.API
        package let evalId: String
    }
}

extension OpenAI.Path.Eval {
    public var runs: OpenAI.Path.Eval.Runs { .init(contract: contract, evalId: evalId) }
}

extension OpenAI.Path.Eval.Runs {
    public func list(
        after: String? = nil,
        limit: Int64? = nil,
        order: OpenAIContracts3.Evals.Runs.Request.ListQuery.Order? = nil,
        status: OpenAIContracts3.Evals.Runs.Request.ListQuery.Status? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.EvalRunList {
        try await self.contract.evals.runs.list(evalId: self.evalId, OpenAIContracts3.Evals.Runs.Request.ListQuery(after: after, limit: limit, order: order, status: status))
    }

    public func create(dataSource: OpenAIContracts3.Evals.Runs.Request.Create.DataSource, name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.EvalRun {
        try await self.contract.evals.runs.create(evalId: self.evalId, OpenAIContracts3.Evals.Runs.Request.Create(dataSource: dataSource, name: name, metadata: metadata))
    }
}
