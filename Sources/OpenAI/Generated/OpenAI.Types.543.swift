public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOauthRefreshResource: Hashable, Sendable, JSON.Coded {
        public var tokenEndpoint: String
        public var clientId: String
        public var tokenEndpointAuth: OpenAI.McpOauthTokenEndpointAuthResource
        public var resource: String?
        public var scope: String?

        public init(tokenEndpoint: String, clientId: String, tokenEndpointAuth: OpenAI.McpOauthTokenEndpointAuthResource, resource: String? = nil, scope: String? = nil) {
            self.tokenEndpoint = tokenEndpoint
            self.clientId = clientId
            self.tokenEndpointAuth = tokenEndpointAuth
            self.resource = resource
            self.scope = scope
        }
    }
}

extension OpenAI {
    public enum VaultCredentialNetworkingResource: Hashable, Sendable, JSON.Coded {
        indirect case vaultCredentialNetworkingResourceUnrestricted(OpenAI.VaultCredentialNetworkingResourceUnrestricted)
        indirect case vaultCredentialNetworkingResourceLimited(OpenAI.VaultCredentialNetworkingResourceLimited)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("limited") {
                        return .vaultCredentialNetworkingResourceLimited(try OpenAI.VaultCredentialNetworkingResourceLimited.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("unrestricted") {
                        return .vaultCredentialNetworkingResourceUnrestricted(try OpenAI.VaultCredentialNetworkingResourceUnrestricted.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .vaultCredentialNetworkingResourceUnrestricted(let value): try OpenAI.VaultCredentialNetworkingResourceUnrestricted.coder.json(value)
                    case .vaultCredentialNetworkingResourceLimited(let value): try OpenAI.VaultCredentialNetworkingResourceLimited.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
