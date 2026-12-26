public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedVaultResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedVaultResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .vaultDeleted
        }

        private init(id: String, object: OpenAI.DeletedVaultResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedVaultResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedVaultResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDeleted = "vault.deleted"
    }
}
