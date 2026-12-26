public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUser: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectUser.Object
        public var id: String
        public var role: String
        public var addedAt: Int64
        public var name: String?
        public var email: String?

        public init(id: String, role: String, addedAt: Int64, name: String? = nil, email: String? = nil) {
            self.id = id
            self.role = role
            self.addedAt = addedAt
            self.name = name
            self.email = email
            self.object = .organizationProjectUser
        }

        private init(object: OpenAI.ProjectUser.Object, id: String, role: String, addedAt: Int64, name: String?, email: String?) {
            self.object = object
            self.id = id
            self.role = role
            self.addedAt = addedAt
            self.name = name
            self.email = email
        }
    }
}

extension OpenAI.ProjectUser.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectUser {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectUser = "organization.project.user"
    }
}
