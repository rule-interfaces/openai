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

extension OpenAI.GroupMemberUser.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "tenant_user": .tenantUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .tenantUser: "tenant_user"
        case .other(let value): value
        }
    }
}

extension OpenAI.GroupMemberUser {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case tenantUser
        case other(String)
    }
}
