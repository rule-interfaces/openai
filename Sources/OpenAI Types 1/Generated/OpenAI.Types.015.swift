public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAssistantResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public let object: OpenAI.DeleteAssistantResponse.Object

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .assistantDeleted
        }

        private init(id: String, deleted: Bool, object: OpenAI.DeleteAssistantResponse.Object) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension OpenAI.DeleteAssistantResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeleteAssistantResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistantDeleted = "assistant.deleted"
    }
}
