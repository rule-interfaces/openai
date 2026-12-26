public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSessionResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedSessionResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .agentSessionDeleted
        }

        private init(id: String, object: OpenAI.DeletedSessionResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedSessionResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedSessionResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionDeleted = "agent.session.deleted"
    }
}
