public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedConversationResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.DeletedConversationResource.Object
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
            self.object = .conversationDeleted
        }

        private init(object: OpenAI.DeletedConversationResource.Object, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAI.DeletedConversationResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedConversationResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversationDeleted = "conversation.deleted"
    }
}
