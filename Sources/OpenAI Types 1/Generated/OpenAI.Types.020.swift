public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionDeleted: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ChatCompletionDeleted.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .chatCompletionDeleted
        }

        private init(object: OpenAI.ChatCompletionDeleted.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.ChatCompletionDeleted.Object {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletionDeleted = "chat.completion.deleted"
    }
}
