public import JSON

extension OpenAI {
    public enum RotateMcpOauthTokenEndpointAuthParam: Hashable, Sendable, JSON.Coded {
        indirect case rotateMcpOauthTokenEndpointAuthParamClientSecretBasic(OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic)
        indirect case rotateMcpOauthTokenEndpointAuthParamClientSecretPost(OpenAI.RotateMcpOauthTokenEndpointAuthParamClientSecretPost)
        case other(JSON)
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
}

extension OpenAI {
    public enum BetaInputAudioParam: Hashable, Sendable, JSON.Coded {
        indirect case betaInputAudioUrlParam(OpenAI.BetaInputAudioUrlParam)
        indirect case betaInputAudioFileParam(OpenAI.BetaInputAudioFileParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_audio") {
                        do throws(JSON.Error) { return .betaInputAudioUrlParam(try OpenAI.BetaInputAudioUrlParam.coder.parse(json: json)) } catch {}
                    }
                    if json.isObject && json["type"] == .string("input_audio") { return .betaInputAudioFileParam(try OpenAI.BetaInputAudioFileParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaInputAudioUrlParam(let value): try OpenAI.BetaInputAudioUrlParam.coder.json(value)
                    case .betaInputAudioFileParam(let value): try OpenAI.BetaInputAudioFileParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
