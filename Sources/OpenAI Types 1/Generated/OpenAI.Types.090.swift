public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedAgentResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedAgentResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .agentDeleted
        }

        private init(id: String, object: OpenAI.DeletedAgentResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedAgentResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedAgentResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentDeleted = "agent.deleted"
    }
}
