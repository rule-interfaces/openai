public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendAlertDeletedResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.ProjectSpendAlertDeletedResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .projectSpendAlertDeleted
        }

        private init(id: String, object: OpenAI.ProjectSpendAlertDeletedResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.ProjectSpendAlertDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectSpendAlertDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectSpendAlertDeleted = "project.spend_alert.deleted"
    }
}
