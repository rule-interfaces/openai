public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSpendLimitDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationSpendLimitDeletedResource.Object
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
            self.object = .organizationSpendLimitDeleted
        }

        private init(object: OpenAI.OrganizationSpendLimitDeletedResource.Object, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.OrganizationSpendLimitDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationSpendLimitDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationSpendLimitDeleted = "organization.spend_limit.deleted"
    }
}
