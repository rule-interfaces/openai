public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccountDeleteResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectServiceAccountDeleteResponse.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationProjectServiceAccountDeleted
        }

        private init(object: OpenAI.ProjectServiceAccountDeleteResponse.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.ProjectServiceAccountDeleteResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectServiceAccountDeleteResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectServiceAccountDeleted = "organization.project.service_account.deleted"
    }
}
