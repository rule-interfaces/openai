public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateVaultCredentialAuthParamMcpOauth: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RotateVaultCredentialAuthParamMcpOauth.TypeValue
        public var accessToken: String?
        public var expiresAt: String?
        public var refresh: OpenAI.RotateMcpOauthRefreshParam?

        public init(accessToken: String? = nil, expiresAt: String? = nil, refresh: OpenAI.RotateMcpOauthRefreshParam? = nil) {
            self.accessToken = accessToken
            self.expiresAt = expiresAt
            self.refresh = refresh
            self.type = .mcpOauth
        }

        private init(type: OpenAI.RotateVaultCredentialAuthParamMcpOauth.TypeValue, accessToken: String?, expiresAt: String?, refresh: OpenAI.RotateMcpOauthRefreshParam?) {
            self.type = type
            self.accessToken = accessToken
            self.expiresAt = expiresAt
            self.refresh = refresh
        }
    }
}

extension OpenAI.RotateVaultCredentialAuthParamMcpOauth.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RotateVaultCredentialAuthParamMcpOauth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpOauth = "mcp_oauth"
    }
}
