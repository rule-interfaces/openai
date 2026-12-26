public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialAuthResourceMcpOauth: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VaultCredentialAuthResourceMcpOauth.TypeValue
        public var mcpServerUrl: String
        public var expiresAt: String?
        public var refresh: OpenAI.McpOauthRefreshResource?

        public init(mcpServerUrl: String, expiresAt: String? = nil, refresh: OpenAI.McpOauthRefreshResource? = nil) {
            self.mcpServerUrl = mcpServerUrl
            self.expiresAt = expiresAt
            self.refresh = refresh
            self.type = .mcpOauth
        }

        private init(type: OpenAI.VaultCredentialAuthResourceMcpOauth.TypeValue, mcpServerUrl: String, expiresAt: String?, refresh: OpenAI.McpOauthRefreshResource?) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
            self.expiresAt = expiresAt
            self.refresh = refresh
        }
    }
}

extension OpenAI.VaultCredentialAuthResourceMcpOauth.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialAuthResourceMcpOauth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpOauth = "mcp_oauth"
    }
}
