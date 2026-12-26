public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedThreadResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedThreadResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .chatkitThreadDeleted
        }

        private init(id: String, object: OpenAI.DeletedThreadResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedThreadResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedThreadResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitThreadDeleted = "chatkit.thread.deleted"
    }
}
