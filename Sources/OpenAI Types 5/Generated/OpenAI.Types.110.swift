public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVaultCredentialAuthParamMcpOauth: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateVaultCredentialAuthParamMcpOauth.TypeValue
        public var mcpServerUrl: String
        public var accessToken: String
        public var expiresAt: String?
        public var refresh: OpenAI.CreateMcpOauthRefreshParam?

        public init(mcpServerUrl: String, accessToken: String, expiresAt: String? = nil, refresh: OpenAI.CreateMcpOauthRefreshParam? = nil) {
            self.mcpServerUrl = mcpServerUrl
            self.accessToken = accessToken
            self.expiresAt = expiresAt
            self.refresh = refresh
            self.type = .mcpOauth
        }

        private init(type: OpenAI.CreateVaultCredentialAuthParamMcpOauth.TypeValue, mcpServerUrl: String, accessToken: String, expiresAt: String?, refresh: OpenAI.CreateMcpOauthRefreshParam?) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
            self.accessToken = accessToken
            self.expiresAt = expiresAt
            self.refresh = refresh
        }
    }
}

extension OpenAI.CreateVaultCredentialAuthParamMcpOauth.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateVaultCredentialAuthParamMcpOauth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpOauth = "mcp_oauth"
    }
}
