public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.RoleDeletedResource.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .roleDeleted
        }

        private init(object: OpenAI.RoleDeletedResource.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.RoleDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.RoleDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleDeleted = "role.deleted"
    }
}
