public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRoleAssignment: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.GroupRoleAssignment.Object
        public var group: OpenAI.Group
        public var role: OpenAI.Role

        public init(group: OpenAI.Group, role: OpenAI.Role) {
            self.group = group
            self.role = role
            self.object = .groupRole
        }

        private init(object: OpenAI.GroupRoleAssignment.Object, group: OpenAI.Group, role: OpenAI.Role) {
            self.object = object
            self.group = group
            self.role = role
        }
    }
}

extension OpenAI.GroupRoleAssignment.Object {
    public var description: String { rawValue }
}

extension OpenAI.GroupRoleAssignment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRole = "group.role"
    }
}
