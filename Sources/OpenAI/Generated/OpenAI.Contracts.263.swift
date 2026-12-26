public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI.Path.Vault {
    public struct Credentials: Sendable {
        package let contract: OpenAIContracts.API
        package let vaultId: String
    }
}

extension OpenAI.Path.Vault {
    public var credentials: OpenAI.Path.Vault.Credentials { .init(contract: contract, vaultId: vaultId) }
}

extension OpenAI.Path.Vault.Credentials {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Vaults.Credentials.Request.ListQuery.Order? = nil,
        after: String? = nil,
        metadata: [String: String]? = nil,
        status: OpenAI.VaultStatusFilterParamIndexedForm? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialListResource {
        try await self.contract.vaults.credentials.list(
            vaultId: self.vaultId,
            OpenAIContracts4.Vaults.Credentials.Request.ListQuery(limit: limit, order: order, after: after, metadata: metadata, status: status)
        )
    }

    public func create(name: String, auth: OpenAI.CreateVaultCredentialAuthParam, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource {
        try await self.contract.vaults.credentials.create(vaultId: self.vaultId, OpenAIContracts4.Vaults.Credentials.Request.Create(name: name, auth: auth, metadata: metadata))
    }
}
