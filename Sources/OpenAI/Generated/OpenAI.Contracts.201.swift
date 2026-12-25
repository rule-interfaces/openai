extension OpenAI.Path {
    public struct Vaults: Sendable {
        let contract: OpenAI.API
        public func list(
            limit: Int64? = nil,
            order: OpenAI.API.Vaults.Request.ListQuery.Order? = nil,
            after: String? = nil,
            metadata: [String: String]? = nil,
            status: OpenAI.API.Vaults.Request.ListQuery.Status? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.VaultListResource {
            try await self.contract.vaults.list(OpenAI.API.Vaults.Request.ListQuery(limit: limit, order: order, after: after, metadata: metadata, status: status))
        }
        public func create(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultResource {
            try await self.contract.vaults.create(OpenAI.API.Vaults.Request.Create(name: name, metadata: metadata))
        }
    }
}
