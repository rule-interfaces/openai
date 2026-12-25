public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMemberUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var userType: OpenAI.GroupMemberUser.UserType
        public var email: String?
        public var picture: String?
        public var isServiceAccount: Bool?

        public init(id: String, name: String, userType: OpenAI.GroupMemberUser.UserType, email: String? = nil, picture: String? = nil, isServiceAccount: Bool? = nil) {
            self.id = id
            self.name = name
            self.userType = userType
            self.email = email
            self.picture = picture
            self.isServiceAccount = isServiceAccount
        }
    }
}

extension OpenAI.GroupMemberUser {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case tenantUser
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "tenant_user": .tenantUser
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .tenantUser: "tenant_user"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUserDeletedResource: Hashable, Sendable, JSON.Coded {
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
    public struct GroupListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.GroupResponse]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.GroupResponse], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var isScimManaged: Bool
        public var groupType: OpenAI.GroupResponse.GroupType

        public init(id: String, name: String, createdAt: Int64, isScimManaged: Bool, groupType: OpenAI.GroupResponse.GroupType) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.isScimManaged = isScimManaged
            self.groupType = groupType
        }
    }
}

extension OpenAI.GroupResponse {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case group
        case tenantGroup
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "group": .group
                case "tenant_group": .tenantGroup
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .group: "group"
            case .tenantGroup: "tenant_group"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupResourceWithSuccess: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var isScimManaged: Bool

        public init(id: String, name: String, createdAt: Int64, isScimManaged: Bool) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.isScimManaged = isScimManaged
        }
    }
}
