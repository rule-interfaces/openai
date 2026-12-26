public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUserDeleteResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectUserDeleteResponse.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationProjectUserDeleted
        }

        private init(object: OpenAI.ProjectUserDeleteResponse.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.ProjectUserDeleteResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectUserDeleteResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectUserDeleted = "organization.project.user.deleted"
    }
}
