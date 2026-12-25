public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedRoleDetails: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var permissions: [String]
        public var resourceType: String
        public var predefinedRole: Bool
        public var description: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var createdBy: String?
        public var createdByUserObj: JSON?
        public var metadata: JSON?
        public var assignmentSources: [OpenAI.AssignedRoleDetails.AssignmentSources]?

        public init(
            id: String,
            name: String,
            permissions: [String],
            resourceType: String,
            predefinedRole: Bool,
            description: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            createdBy: String? = nil,
            createdByUserObj: JSON? = nil,
            metadata: JSON? = nil,
            assignmentSources: [OpenAI.AssignedRoleDetails.AssignmentSources]? = nil
        ) {
            self.id = id
            self.name = name
            self.permissions = permissions
            self.resourceType = resourceType
            self.predefinedRole = predefinedRole
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.createdByUserObj = createdByUserObj
            self.metadata = metadata
            self.assignmentSources = assignmentSources
        }
    }
}

extension OpenAI.AssignedRoleDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignmentSources: Hashable, Sendable, JSON.Coded {
        public var principalId: String
        public var principalType: String

        public init(principalId: String, principalType: String) {
            self.principalId = principalId
            self.principalType = principalType
        }
    }
}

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
    public struct UserListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.GroupUser]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.GroupUser], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUserAssignment: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var userId: String
        public var groupId: String

        public init(object: String, userId: String, groupId: String) {
            self.object = object
            self.userId = userId
            self.groupId = groupId
        }
    }
}
