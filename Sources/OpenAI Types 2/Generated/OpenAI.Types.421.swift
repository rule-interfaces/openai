public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateMcpOauthTokenEndpointAuthParamClientSecretPost: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.TypeValue
        public var clientSecret: String?

        public init(clientSecret: String? = nil) {
            self.clientSecret = clientSecret
            self.type = .clientSecretPost
        }

        private init(type: OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.TypeValue, clientSecret: String?) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSecretPost = "client_secret_post"
    }
}
