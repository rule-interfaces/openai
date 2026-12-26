public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionArtifactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.SessionArtifactResource.Object
        public var sessionId: String
        public var environmentId: String
        public var turnId: String
        public var path: String
        public var sizeBytes: Int64
        public var createdAt: Int64

        public init(id: String, sessionId: String, environmentId: String, turnId: String, path: String, sizeBytes: Int64, createdAt: Int64) {
            self.id = id
            self.sessionId = sessionId
            self.environmentId = environmentId
            self.turnId = turnId
            self.path = path
            self.sizeBytes = sizeBytes
            self.createdAt = createdAt
            self.object = .agentSessionArtifact
        }

        private init(id: String, object: OpenAI.SessionArtifactResource.Object, sessionId: String, environmentId: String, turnId: String, path: String, sizeBytes: Int64, createdAt: Int64) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.environmentId = environmentId
            self.turnId = turnId
            self.path = path
            self.sizeBytes = sizeBytes
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.SessionArtifactResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SessionArtifactResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionArtifact = "agent.session.artifact"
    }
}
