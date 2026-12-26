public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.ConversationResource.Object
        public var metadata: [String: String]
        public var createdAt: Int64

        public init(id: String, metadata: [String: String], createdAt: Int64) {
            self.id = id
            self.metadata = metadata
            self.createdAt = createdAt
            self.object = .conversation
        }

        private init(id: String, object: OpenAI.ConversationResource.Object, metadata: [String: String], createdAt: Int64) {
            self.id = id
            self.object = object
            self.metadata = metadata
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.ConversationResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ConversationResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}
