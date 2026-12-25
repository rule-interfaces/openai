public import JSON
public import JSON_Macros

extension OpenAI {
    public enum VaultCredentialNetworkingParam: Hashable, Sendable, JSON.Coded {
        indirect case vaultCredentialNetworkingParamUnrestricted(OpenAI.VaultCredentialNetworkingParamUnrestricted)
        indirect case vaultCredentialNetworkingParamLimited(OpenAI.VaultCredentialNetworkingParamLimited)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("limited") { return .vaultCredentialNetworkingParamLimited(try OpenAI.VaultCredentialNetworkingParamLimited.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("unrestricted") {
                        return .vaultCredentialNetworkingParamUnrestricted(try OpenAI.VaultCredentialNetworkingParamUnrestricted.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .vaultCredentialNetworkingParamUnrestricted(let value): try OpenAI.VaultCredentialNetworkingParamUnrestricted.coder.json(value)
                    case .vaultCredentialNetworkingParamLimited(let value): try OpenAI.VaultCredentialNetworkingParamLimited.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialAuthResourceMcpOauth: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mcpServerUrl: String
        public var expiresAt: String?
        public var refresh: OpenAI.McpOauthRefreshResource?

        public init(type: String, mcpServerUrl: String, expiresAt: String? = nil, refresh: OpenAI.McpOauthRefreshResource? = nil) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
            self.expiresAt = expiresAt
            self.refresh = refresh
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialAuthResourceStaticBearer: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mcpServerUrl: String

        public init(type: String, mcpServerUrl: String) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialAuthResourceEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var secretName: String
        public var networking: OpenAI.VaultCredentialNetworkingResource

        public init(type: String, secretName: String, networking: OpenAI.VaultCredentialNetworkingResource) {
            self.type = type
            self.secretName = secretName
            self.networking = networking
        }
    }
}
