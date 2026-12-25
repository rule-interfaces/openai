public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreationSettings: Hashable, Sendable, JSON.Coded {
        public var userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowance
        public var serviceAccountKeys: OpenAI.ApiKeyCreationAllowance

        public init(userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowance, serviceAccountKeys: OpenAI.ApiKeyCreationAllowance) {
            self.userOwnedProjectKeys = userOwnedProjectKeys
            self.serviceAccountKeys = serviceAccountKeys
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreationAllowanceInputParam: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool

        public init(allowed: Bool) {
            self.allowed = allowed
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultPermissions: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictedPermissions: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var scopes: [String]

        public init(type: String, scopes: [String]) {
            self.type = type
            self.scopes = scopes
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryVerification: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var discoveryUrl: String?

        public init(type: String, discoveryUrl: String? = nil) {
            self.type = type
            self.discoveryUrl = discoveryUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadedJwksVerification: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var jwks: JSON

        public init(type: String, jwks: JSON) {
            self.type = type
            self.jwks = jwks
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transformation: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var expression: String

        public init(attribute: String, expression: String) {
            self.attribute = attribute
            self.expression = expression
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsExternalStorageProviderResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var accountId: String
        public var region: String
        public var bucket: String
        public var roleArn: String
        public var externalId: String

        public init(type: String, accountId: String, region: String, bucket: String, roleArn: String, externalId: String) {
            self.type = type
            self.accountId = accountId
            self.region = region
            self.bucket = bucket
            self.roleArn = roleArn
            self.externalId = externalId
        }
    }
}
