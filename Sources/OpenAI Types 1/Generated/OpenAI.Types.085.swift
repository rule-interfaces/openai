public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedMemoryResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSessionArtifactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedSessionArtifactResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .agentSessionArtifactDeleted
        }

        private init(id: String, object: OpenAI.DeletedSessionArtifactResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedSessionArtifactResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedSessionArtifactResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionArtifactDeleted = "agent.session.artifact.deleted"
    }
}
