public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreationSettingsInputParam: Hashable, Sendable, JSON.Coded {
        public var userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowanceInputParam?
        public var serviceAccountKeys: OpenAI.ApiKeyCreationAllowanceInputParam?

        public init(userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowanceInputParam? = nil, serviceAccountKeys: OpenAI.ApiKeyCreationAllowanceInputParam? = nil) {
            self.userOwnedProjectKeys = userOwnedProjectKeys
            self.serviceAccountKeys = serviceAccountKeys
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformFederationRuleListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.PlatformFederationRule]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.PlatformFederationRule], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultPermissionsParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictedPermissionsParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var scopes: [String]

        public init(type: String, scopes: [String]) {
            self.type = type
            self.scopes = scopes
        }
    }
}
