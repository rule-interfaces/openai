public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpOauthTokenEndpointAuthParamNone: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpOauthTokenEndpointAuthParamClientSecretBasic: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var clientSecret: String

        public init(type: String, clientSecret: String) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpOauthTokenEndpointAuthParamClientSecretPost: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var clientSecret: String

        public init(type: String, clientSecret: String) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI {
    public enum McpOauthTokenEndpointAuthResource: Hashable, Sendable, JSON.Coded {
        indirect case mcpOauthTokenEndpointAuthResourceNone(OpenAI.McpOauthTokenEndpointAuthResourceNone)
        indirect case mcpOauthTokenEndpointAuthResourceClientSecretBasic(OpenAI.McpOauthTokenEndpointAuthResourceClientSecretBasic)
        indirect case mcpOauthTokenEndpointAuthResourceClientSecretPost(OpenAI.McpOauthTokenEndpointAuthResourceClientSecretPost)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("none") { return .mcpOauthTokenEndpointAuthResourceNone(try OpenAI.McpOauthTokenEndpointAuthResourceNone.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("client_secret_basic") {
                        return .mcpOauthTokenEndpointAuthResourceClientSecretBasic(try OpenAI.McpOauthTokenEndpointAuthResourceClientSecretBasic.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("client_secret_post") {
                        return .mcpOauthTokenEndpointAuthResourceClientSecretPost(try OpenAI.McpOauthTokenEndpointAuthResourceClientSecretPost.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .mcpOauthTokenEndpointAuthResourceNone(let value): try OpenAI.McpOauthTokenEndpointAuthResourceNone.coder.json(value)
                    case .mcpOauthTokenEndpointAuthResourceClientSecretBasic(let value): try OpenAI.McpOauthTokenEndpointAuthResourceClientSecretBasic.coder.json(value)
                    case .mcpOauthTokenEndpointAuthResourceClientSecretPost(let value): try OpenAI.McpOauthTokenEndpointAuthResourceClientSecretPost.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
