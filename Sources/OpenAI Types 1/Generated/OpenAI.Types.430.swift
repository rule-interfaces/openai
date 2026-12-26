public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpOauthTokenEndpointAuthParamClientSecretBasic: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.TypeValue
        public var clientSecret: String

        public init(clientSecret: String) {
            self.clientSecret = clientSecret
            self.type = .clientSecretBasic
        }

        private init(type: OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.TypeValue, clientSecret: String) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSecretBasic = "client_secret_basic"
    }
}
