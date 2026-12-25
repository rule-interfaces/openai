extension OpenAI.Path {
    public struct Models: Sendable {
        let contract: OpenAI.API
        public func list(limit: Int64? = nil, order: OpenAI.API.Models.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ListModelsResponse {
            try await self.contract.models.list(OpenAI.API.Models.Request.ListQuery(limit: limit, order: order, after: after))
        }
    }
}
