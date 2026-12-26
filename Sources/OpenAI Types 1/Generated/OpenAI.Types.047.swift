public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUserDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.GroupUserDeletedResource.Object
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
            self.object = .groupUserDeleted
        }

        private init(object: OpenAI.GroupUserDeletedResource.Object, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.GroupUserDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.GroupUserDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupUserDeleted = "group.user.deleted"
    }
}
