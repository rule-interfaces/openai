import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Vault {
    public struct Credential: Sendable {
        package let contract: OpenAIContracts.API
        package let vaultId: String
        package let credentialId: String
    }
}

extension OpenAI.Path.Vault {
    public func credential(_ credentialId: String) -> OpenAI.Path.Vault.Credential { .init(contract: contract, vaultId: vaultId, credentialId: credentialId) }
}

extension OpenAI.Path.Vault.Credential {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource { try await self.contract.vaults.credentials.get(vaultId: self.vaultId, credentialId: self.credentialId) }

    public func update(auth: OpenAI.RotateVaultCredentialAuthParam? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource {
        try await self.contract.vaults.credentials.update(vaultId: self.vaultId, credentialId: self.credentialId, OpenAIContracts4.Vaults.Credentials.Request.Update(auth: auth, metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedVaultCredentialResource {
        try await self.contract.vaults.credentials.delete(vaultId: self.vaultId, credentialId: self.credentialId)
    }
}
