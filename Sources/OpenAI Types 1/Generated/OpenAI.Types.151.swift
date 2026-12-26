public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningCheckpointPermission: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var projectId: String
        public let object: OpenAI.FineTuningCheckpointPermission.Object

        public init(id: String, createdAt: Int64, projectId: String) {
            self.id = id
            self.createdAt = createdAt
            self.projectId = projectId
            self.object = .checkpointPermission
        }

        private init(id: String, createdAt: Int64, projectId: String, object: OpenAI.FineTuningCheckpointPermission.Object) {
            self.id = id
            self.createdAt = createdAt
            self.projectId = projectId
            self.object = object
        }
    }
}

extension OpenAI.FineTuningCheckpointPermission.Object {
    public var description: String { rawValue }
}

extension OpenAI.FineTuningCheckpointPermission {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case checkpointPermission = "checkpoint.permission"
    }
}
