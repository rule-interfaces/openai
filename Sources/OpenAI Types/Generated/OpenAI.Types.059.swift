public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.VaultCredentialResource.Object
        public var vaultId: String
        public var name: String
        public var auth: OpenAI.VaultCredentialAuthResource
        public var metadata: [String: String]
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, vaultId: String, name: String, auth: OpenAI.VaultCredentialAuthResource, metadata: [String: String], createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.vaultId = vaultId
            self.name = name
            self.auth = auth
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .vaultCredential
        }

        private init(
            id: String,
            object: OpenAI.VaultCredentialResource.Object,
            vaultId: String,
            name: String,
            auth: OpenAI.VaultCredentialAuthResource,
            metadata: [String: String],
            createdAt: Int64,
            updatedAt: Int64
        ) {
            self.id = id
            self.object = object
            self.vaultId = vaultId
            self.name = name
            self.auth = auth
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension OpenAI.VaultCredentialResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultCredential = "vault.credential"
    }
}
