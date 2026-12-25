public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var object: String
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
            object: String,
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var email: String?
        public var name: String?
        public var picture: String?
        public var enabled: Bool?
        public var banned: Bool?
        public var bannedAt: Int64?

        public init(object: String, id: String, email: String? = nil, name: String? = nil, picture: String? = nil, enabled: Bool? = nil, banned: Bool? = nil, bannedAt: Int64? = nil) {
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
        public var object: String
        public var data: [OpenAI.User.Projects.Data]

        public init(object: String, data: [OpenAI.User.Projects.Data]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var deleted: Bool

        public init(object: String, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}
