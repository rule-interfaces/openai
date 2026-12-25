extension OpenAI.Path {
    public struct Vault: Sendable {
        let contract: OpenAI.API
        let vaultId: String
        public var credentials: OpenAI.Path.Vault.Credentials { .init(contract: contract, vaultId: vaultId) }
        public func credential(_ credentialId: String) -> OpenAI.Path.Vault.Credential { .init(contract: contract, vaultId: vaultId, credentialId: credentialId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.VaultResource { try await self.contract.vaults.get(vaultId: self.vaultId) }
        public func update(metadata: [String: String]? = nil, name: String? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultResource {
            try await self.contract.vaults.update(vaultId: self.vaultId, OpenAI.API.Vaults.Request.Update(metadata: metadata, name: name))
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedVaultResource { try await self.contract.vaults.delete(vaultId: self.vaultId) }

        public struct Credentials: Sendable {
            let contract: OpenAI.API
            let vaultId: String
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Vaults.Credentials.Request.ListQuery.Order? = nil,
                after: String? = nil,
                metadata: [String: String]? = nil,
                status: OpenAI.API.Vaults.Credentials.Request.ListQuery.Status? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialListResource {
                try await self.contract.vaults.credentials.list(
                    vaultId: self.vaultId,
                    OpenAI.API.Vaults.Credentials.Request.ListQuery(limit: limit, order: order, after: after, metadata: metadata, status: status)
                )
            }
            public func create(name: String, auth: OpenAI.CreateVaultCredentialAuthParam, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource {
                try await self.contract.vaults.credentials.create(vaultId: self.vaultId, OpenAI.API.Vaults.Credentials.Request.Create(name: name, auth: auth, metadata: metadata))
            }
        }

        public struct Credential: Sendable {
            let contract: OpenAI.API
            let vaultId: String
            let credentialId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource { try await self.contract.vaults.credentials.get(vaultId: self.vaultId, credentialId: self.credentialId) }
            public func update(auth: OpenAI.RotateVaultCredentialAuthParam? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource {
                try await self.contract.vaults.credentials.update(vaultId: self.vaultId, credentialId: self.credentialId, OpenAI.API.Vaults.Credentials.Request.Update(auth: auth, metadata: metadata))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedVaultCredentialResource {
                try await self.contract.vaults.credentials.delete(vaultId: self.vaultId, credentialId: self.credentialId)
            }
        }
    }
}
