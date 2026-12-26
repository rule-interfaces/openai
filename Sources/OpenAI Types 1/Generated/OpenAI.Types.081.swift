public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentFileResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.EnvironmentFileResource.Object
        public var environmentId: String
        public var path: String
        public var sizeBytes: Int64

        public init(environmentId: String, path: String, sizeBytes: Int64) {
            self.environmentId = environmentId
            self.path = path
            self.sizeBytes = sizeBytes
            self.object = .agentEnvironmentFile
        }

        private init(object: OpenAI.EnvironmentFileResource.Object, environmentId: String, path: String, sizeBytes: Int64) {
            self.object = object
            self.environmentId = environmentId
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}

extension OpenAI.EnvironmentFileResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentFileResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentEnvironmentFile = "agent.environment.file"
    }
}
