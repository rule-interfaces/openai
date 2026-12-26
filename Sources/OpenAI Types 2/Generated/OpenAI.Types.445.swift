public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOauthTokenEndpointAuthResourceClientSecretBasic: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpOauthTokenEndpointAuthResourceClientSecretBasic.TypeValue

        public init() {
            self.type = .clientSecretBasic
        }

        private init(type: OpenAI.McpOauthTokenEndpointAuthResourceClientSecretBasic.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.McpOauthTokenEndpointAuthResourceClientSecretBasic.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpOauthTokenEndpointAuthResourceClientSecretBasic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSecretBasic = "client_secret_basic"
    }
}
