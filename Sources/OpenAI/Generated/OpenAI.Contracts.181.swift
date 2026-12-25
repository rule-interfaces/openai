extension OpenAI.Path {
    public struct Evals: Sendable {
        let contract: OpenAI.API
        public func list(
            after: String? = nil,
            limit: Int64? = nil,
            order: OpenAI.API.Evals.Request.ListQuery.Order? = nil,
            orderBy: OpenAI.API.Evals.Request.ListQuery.OrderBy? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.EvalList { try await self.contract.evals.list(OpenAI.API.Evals.Request.ListQuery(after: after, limit: limit, order: order, orderBy: orderBy)) }
        public func create(
            dataSourceConfig: OpenAI.API.Evals.Request.Create.DataSourceConfig,
            testingCriteria: [OpenAI.API.Evals.Request.Create.TestingCriteria],
            name: String? = nil,
            metadata: [String: String]? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.Eval {
            try await self.contract.evals.create(OpenAI.API.Evals.Request.Create(dataSourceConfig: dataSourceConfig, testingCriteria: testingCriteria, name: name, metadata: metadata))
        }
    }
}
