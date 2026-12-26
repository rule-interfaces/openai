public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSpendAlertDeletedResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.OrganizationSpendAlertDeletedResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationSpendAlertDeleted
        }

        private init(id: String, object: OpenAI.OrganizationSpendAlertDeletedResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.OrganizationSpendAlertDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationSpendAlertDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationSpendAlertDeleted = "organization.spend_alert.deleted"
    }
}
