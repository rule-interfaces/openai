public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedRoleAssignmentResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool

        public init(object: String, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUserAssignment: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.GroupUserAssignment.Object
        public var userId: String
        public var groupId: String

        public init(userId: String, groupId: String) {
            self.userId = userId
            self.groupId = groupId
            self.object = .groupUser
        }

        private init(object: OpenAI.GroupUserAssignment.Object, userId: String, groupId: String) {
            self.object = object
            self.userId = userId
            self.groupId = groupId
        }
    }
}

extension OpenAI.GroupUserAssignment.Object {
    public var description: String { rawValue }
}

extension OpenAI.GroupUserAssignment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupUser = "group.user"
    }
}
