public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum RotateMcpOauthTokenEndpointAuthParam: Hashable, Sendable, JSON.Coded {
        indirect case rotateMcpOauthTokenEndpointAuthParamClientSecretBasic(OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic)
        indirect case rotateMcpOauthTokenEndpointAuthParamClientSecretPost(OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost)
        case other(JSON)
    }
}

extension OpenAI.RotateMcpOauthTokenEndpointAuthParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("client_secret_basic") {
                    return .rotateMcpOauthTokenEndpointAuthParamClientSecretBasic(try OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("client_secret_post") {
                    return .rotateMcpOauthTokenEndpointAuthParamClientSecretPost(try OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rotateMcpOauthTokenEndpointAuthParamClientSecretBasic(let value): try OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.coder.json(value)
                case .rotateMcpOauthTokenEndpointAuthParamClientSecretPost(let value): try OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
