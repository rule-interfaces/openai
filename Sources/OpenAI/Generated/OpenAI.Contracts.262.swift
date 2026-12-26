import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path {
    public struct Vault: Sendable {
        package let contract: OpenAIContracts.API
        package let vaultId: String
    }
}

extension OpenAI.Path {
    public func vault(_ vaultId: String) -> OpenAI.Path.Vault { .init(contract: contract, vaultId: vaultId) }
}

extension OpenAI.Path.Vault {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VaultResource { try await self.contract.vaults.get(vaultId: self.vaultId) }

    public func update(metadata: [String: String]? = nil, name: String? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultResource {
        try await self.contract.vaults.update(vaultId: self.vaultId, OpenAIContracts4.Vaults.Request.Update(metadata: metadata, name: name))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedVaultResource { try await self.contract.vaults.delete(vaultId: self.vaultId) }
}
