public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct Vaults: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var vaults: OpenAI.Path.Vaults { .init(contract: contract) }
}

extension OpenAI.Path.Vaults {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Vaults.Request.ListQuery.Order? = nil,
        after: String? = nil,
        metadata: [String: String]? = nil,
        status: OpenAI.VaultStatusFilterParamIndexedForm? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VaultListResource {
        try await self.contract.vaults.list(OpenAIContracts4.Vaults.Request.ListQuery(limit: limit, order: order, after: after, metadata: metadata, status: status))
    }

    public func create(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultResource {
        try await self.contract.vaults.create(OpenAIContracts4.Vaults.Request.Create(name: name, metadata: metadata))
    }
}
