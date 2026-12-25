public import JSON
public import JSON_Macros

extension OpenAI {
    public enum CreateMcpOauthTokenEndpointAuthParam: Hashable, Sendable, JSON.Coded {
        indirect case createMcpOauthTokenEndpointAuthParamNone(OpenAI.CreateMcpOauthTokenEndpointAuthParamNone)
        indirect case createMcpOauthTokenEndpointAuthParamClientSecretBasic(OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic)
        indirect case createMcpOauthTokenEndpointAuthParamClientSecretPost(OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretPost)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("client_secret_basic") {
                        return .createMcpOauthTokenEndpointAuthParamClientSecretBasic(try OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("client_secret_post") {
                        return .createMcpOauthTokenEndpointAuthParamClientSecretPost(try OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("none") {
                        return .createMcpOauthTokenEndpointAuthParamNone(try OpenAI.CreateMcpOauthTokenEndpointAuthParamNone.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createMcpOauthTokenEndpointAuthParamNone(let value): try OpenAI.CreateMcpOauthTokenEndpointAuthParamNone.coder.json(value)
                    case .createMcpOauthTokenEndpointAuthParamClientSecretBasic(let value): try OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.coder.json(value)
                    case .createMcpOauthTokenEndpointAuthParamClientSecretPost(let value): try OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingParamUnrestricted: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingParamLimited: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allowedHosts: [String]

        public init(type: String, allowedHosts: [String]) {
            self.type = type
            self.allowedHosts = allowedHosts
        }
    }
}
