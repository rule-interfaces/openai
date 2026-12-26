public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateMcpOauthTokenEndpointAuthParamClientSecretBasic: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.TypeValue
        public var clientSecret: String?

        public init(clientSecret: String? = nil) {
            self.clientSecret = clientSecret
            self.type = .clientSecretBasic
        }

        private init(type: OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.TypeValue, clientSecret: String?) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSecretBasic = "client_secret_basic"
    }
}
