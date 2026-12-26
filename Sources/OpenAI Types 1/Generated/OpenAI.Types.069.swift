public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteThreadResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public let object: OpenAI.DeleteThreadResponse.Object

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .threadDeleted
        }

        private init(id: String, deleted: Bool, object: OpenAI.DeleteThreadResponse.Object) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension OpenAI.DeleteThreadResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeleteThreadResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadDeleted = "thread.deleted"
    }
}
