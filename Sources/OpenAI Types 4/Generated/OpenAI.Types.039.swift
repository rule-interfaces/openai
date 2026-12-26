public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRoleAssignment: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UserRoleAssignment.Object
        public var user: OpenAI.User
        public var role: OpenAI.Role

        public init(user: OpenAI.User, role: OpenAI.Role) {
            self.user = user
            self.role = role
            self.object = .userRole
        }

        private init(object: OpenAI.UserRoleAssignment.Object, user: OpenAI.User, role: OpenAI.Role) {
            self.object = object
            self.user = user
            self.role = role
        }
    }
}

extension OpenAI.UserRoleAssignment.Object {
    public var description: String { rawValue }
}

extension OpenAI.UserRoleAssignment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userRole = "user.role"
    }
}
