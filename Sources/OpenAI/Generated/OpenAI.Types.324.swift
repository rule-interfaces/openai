public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionResource: Hashable, Sendable, JSON.Coded {
        public var async: Bool

        public init(async: Bool) {
            self.async = async
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalConfigResource: Hashable, Sendable, JSON.Coded {
        public var timeAwareness: Bool

        public init(timeAwareness: Bool) {
            self.timeAwareness = timeAwareness
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVaultCredentialAuthParamMcpOauth: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mcpServerUrl: String
        public var accessToken: String
        public var expiresAt: String?
        public var refresh: OpenAI.CreateMcpOauthRefreshParam?

        public init(type: String, mcpServerUrl: String, accessToken: String, expiresAt: String? = nil, refresh: OpenAI.CreateMcpOauthRefreshParam? = nil) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
            self.accessToken = accessToken
            self.expiresAt = expiresAt
            self.refresh = refresh
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVaultCredentialAuthParamStaticBearer: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mcpServerUrl: String
        public var token: String

        public init(type: String, mcpServerUrl: String, token: String) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
            self.token = token
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVaultCredentialAuthParamEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var secretName: String
        public var secretValue: String
        public var networking: OpenAI.VaultCredentialNetworkingParam

        public init(type: String, secretName: String, secretValue: String, networking: OpenAI.VaultCredentialNetworkingParam) {
            self.type = type
            self.secretName = secretName
            self.secretValue = secretValue
            self.networking = networking
        }
    }
}
