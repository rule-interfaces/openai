public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformProviderDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PlatformProviderDeletedResource.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationWorkloadIdentityProviderDeleted
        }

        private init(object: OpenAI.PlatformProviderDeletedResource.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.PlatformProviderDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.PlatformProviderDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationWorkloadIdentityProviderDeleted = "organization.workload_identity_provider.deleted"
    }
}
