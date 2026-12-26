public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedVaultCredentialResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedVaultCredentialResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .vaultCredentialDeleted
        }

        private init(id: String, object: OpenAI.DeletedVaultCredentialResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedVaultCredentialResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedVaultCredentialResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultCredentialDeleted = "vault.credential.deleted"
    }
}
