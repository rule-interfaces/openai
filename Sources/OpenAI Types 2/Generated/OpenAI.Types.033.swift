public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectModelPermissionsDeleteResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectModelPermissionsDeleteResponse.Object
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
            self.object = .projectModelPermissionsDeleted
        }

        private init(object: OpenAI.ProjectModelPermissionsDeleteResponse.Object, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.ProjectModelPermissionsDeleteResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectModelPermissionsDeleteResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectModelPermissionsDeleted = "project.model_permissions.deleted"
    }
}
