public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendLimitDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectSpendLimitDeletedResource.Object
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
            self.object = .projectSpendLimitDeleted
        }

        private init(object: OpenAI.ProjectSpendLimitDeletedResource.Object, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.ProjectSpendLimitDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectSpendLimitDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectSpendLimitDeleted = "project.spend_limit.deleted"
    }
}
