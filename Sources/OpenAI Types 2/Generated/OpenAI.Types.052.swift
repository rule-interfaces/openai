public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.User.Object
        public var id: String
        public var addedAt: Int64
        public var name: String?
        public var email: String?
        public var role: String?
        public var isDefault: Bool?
        public var created: Int64?
        public var user: OpenAI.User.UserValue?
        public var isServiceAccount: Bool?
        public var isScaleTierAuthorizedPurchaser: Bool?
        public var isScimManaged: Bool?
        public var apiKeyLastUsedAt: Int64?
        public var technicalLevel: String?
        public var developerPersona: String?
        public var projects: OpenAI.User.Projects?

        public init(
            id: String,
            addedAt: Int64,
            name: String? = nil,
            email: String? = nil,
            role: String? = nil,
            isDefault: Bool? = nil,
            created: Int64? = nil,
            user: OpenAI.User.UserValue? = nil,
            isServiceAccount: Bool? = nil,
            isScaleTierAuthorizedPurchaser: Bool? = nil,
            isScimManaged: Bool? = nil,
            apiKeyLastUsedAt: Int64? = nil,
            technicalLevel: String? = nil,
            developerPersona: String? = nil,
            projects: OpenAI.User.Projects? = nil
        ) {
            self.id = id
            self.addedAt = addedAt
            self.name = name
            self.email = email
            self.role = role
            self.isDefault = isDefault
            self.created = created
            self.user = user
            self.isServiceAccount = isServiceAccount
            self.isScaleTierAuthorizedPurchaser = isScaleTierAuthorizedPurchaser
            self.isScimManaged = isScimManaged
            self.apiKeyLastUsedAt = apiKeyLastUsedAt
            self.technicalLevel = technicalLevel
            self.developerPersona = developerPersona
            self.projects = projects
            self.object = .organizationUser
        }

        private init(
            object: OpenAI.User.Object,
            id: String,
            addedAt: Int64,
            name: String?,
            email: String?,
            role: String?,
            isDefault: Bool?,
            created: Int64?,
            user: OpenAI.User.UserValue?,
            isServiceAccount: Bool?,
            isScaleTierAuthorizedPurchaser: Bool?,
            isScimManaged: Bool?,
            apiKeyLastUsedAt: Int64?,
            technicalLevel: String?,
            developerPersona: String?,
            projects: OpenAI.User.Projects?
        ) {
            self.object = object
            self.id = id
            self.addedAt = addedAt
            self.name = name
            self.email = email
            self.role = role
            self.isDefault = isDefault
            self.created = created
            self.user = user
            self.isServiceAccount = isServiceAccount
            self.isScaleTierAuthorizedPurchaser = isScaleTierAuthorizedPurchaser
            self.isScimManaged = isScimManaged
            self.apiKeyLastUsedAt = apiKeyLastUsedAt
            self.technicalLevel = technicalLevel
            self.developerPersona = developerPersona
            self.projects = projects
        }
    }
}

extension OpenAI.User.Object {
    public var description: String { rawValue }
}

extension OpenAI.User.UserValue.Object {
    public var description: String { rawValue }
}

extension OpenAI.User.UserValue {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension OpenAI.User.Projects.Object {
    public var description: String { rawValue }
}

extension OpenAI.User.Projects {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension OpenAI.User.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var role: String?

        public init(id: String? = nil, name: String? = nil, role: String? = nil) {
            self.id = id
            self.name = name
            self.role = role
        }
    }
}

extension OpenAI.User {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUser = "organization.user"
    }
}

extension OpenAI.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.User.UserValue.Object
        public var id: String
        public var email: String?
        public var name: String?
        public var picture: String?
        public var enabled: Bool?
        public var banned: Bool?
        public var bannedAt: Int64?

        public init(id: String, email: String? = nil, name: String? = nil, picture: String? = nil, enabled: Bool? = nil, banned: Bool? = nil, bannedAt: Int64? = nil) {
            self.id = id
            self.email = email
            self.name = name
            self.picture = picture
            self.enabled = enabled
            self.banned = banned
            self.bannedAt = bannedAt
            self.object = .user
        }

        private init(object: OpenAI.User.UserValue.Object, id: String, email: String?, name: String?, picture: String?, enabled: Bool?, banned: Bool?, bannedAt: Int64?) {
            self.object = object
            self.id = id
            self.email = email
            self.name = name
            self.picture = picture
            self.enabled = enabled
            self.banned = banned
            self.bannedAt = bannedAt
        }
    }
}

extension OpenAI.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.User.Projects.Object
        public var data: [OpenAI.User.Projects.Data]

        public init(data: [OpenAI.User.Projects.Data]) {
            self.data = data
            self.object = .list
        }

        private init(object: OpenAI.User.Projects.Object, data: [OpenAI.User.Projects.Data]) {
            self.object = object
            self.data = data
        }
    }
}
