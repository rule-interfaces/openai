public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOauthTokenEndpointAuthResourceClientSecretPost: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpOauthTokenEndpointAuthResourceClientSecretPost.TypeValue

        public init() {
            self.type = .clientSecretPost
        }

        private init(type: OpenAI.McpOauthTokenEndpointAuthResourceClientSecretPost.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.McpOauthTokenEndpointAuthResourceClientSecretPost.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpOauthTokenEndpointAuthResourceClientSecretPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSecretPost = "client_secret_post"
    }
}
