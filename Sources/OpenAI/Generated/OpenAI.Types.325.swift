public import JSON
public import JSON_Macros

extension OpenAI {
    public enum VaultCredentialAuthResource: Hashable, Sendable, JSON.Coded {
        indirect case vaultCredentialAuthResourceMcpOauth(OpenAI.VaultCredentialAuthResourceMcpOauth)
        indirect case vaultCredentialAuthResourceStaticBearer(OpenAI.VaultCredentialAuthResourceStaticBearer)
        indirect case vaultCredentialAuthResourceEnvironmentVariable(OpenAI.VaultCredentialAuthResourceEnvironmentVariable)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("environment_variable") {
                        return .vaultCredentialAuthResourceEnvironmentVariable(try OpenAI.VaultCredentialAuthResourceEnvironmentVariable.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("mcp_oauth") { return .vaultCredentialAuthResourceMcpOauth(try OpenAI.VaultCredentialAuthResourceMcpOauth.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("static_bearer") {
                        return .vaultCredentialAuthResourceStaticBearer(try OpenAI.VaultCredentialAuthResourceStaticBearer.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .vaultCredentialAuthResourceMcpOauth(let value): try OpenAI.VaultCredentialAuthResourceMcpOauth.coder.json(value)
                    case .vaultCredentialAuthResourceStaticBearer(let value): try OpenAI.VaultCredentialAuthResourceStaticBearer.coder.json(value)
                    case .vaultCredentialAuthResourceEnvironmentVariable(let value): try OpenAI.VaultCredentialAuthResourceEnvironmentVariable.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateVaultCredentialAuthParamMcpOauth: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var accessToken: String?
        public var expiresAt: String?
        public var refresh: OpenAI.RotateMcpOauthRefreshParam?

        public init(type: String, accessToken: String? = nil, expiresAt: String? = nil, refresh: OpenAI.RotateMcpOauthRefreshParam? = nil) {
            self.type = type
            self.accessToken = accessToken
            self.expiresAt = expiresAt
            self.refresh = refresh
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateVaultCredentialAuthParamStaticBearer: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var token: String

        public init(type: String, token: String) {
            self.type = type
            self.token = token
        }
    }
}
