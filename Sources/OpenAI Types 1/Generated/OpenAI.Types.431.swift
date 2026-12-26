public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpOauthTokenEndpointAuthParamClientSecretPost: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.TypeValue
        public var clientSecret: String

        public init(clientSecret: String) {
            self.clientSecret = clientSecret
            self.type = .clientSecretPost
        }

        private init(type: OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.TypeValue, clientSecret: String) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSecretPost = "client_secret_post"
    }
}
