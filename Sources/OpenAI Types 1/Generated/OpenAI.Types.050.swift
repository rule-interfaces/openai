public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.GroupDeletedResource.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .groupDeleted
        }

        private init(object: OpenAI.GroupDeletedResource.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.GroupDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.GroupDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDeleted = "group.deleted"
    }
}
