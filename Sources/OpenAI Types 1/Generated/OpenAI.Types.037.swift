public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFineTuningCheckpointPermissionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeleteFineTuningCheckpointPermissionResponse.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .checkpointPermission
        }

        private init(id: String, object: OpenAI.DeleteFineTuningCheckpointPermissionResponse.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeleteFineTuningCheckpointPermissionResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeleteFineTuningCheckpointPermissionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case checkpointPermission = "checkpoint.permission"
    }
}
