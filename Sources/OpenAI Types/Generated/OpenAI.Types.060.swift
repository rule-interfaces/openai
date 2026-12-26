public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI {
    public enum RotateVaultCredentialAuthParam: Hashable, Sendable, JSON.Coded {
        indirect case rotateVaultCredentialAuthParamMcpOauth(OpenAI.RotateVaultCredentialAuthParamMcpOauth)
        indirect case rotateVaultCredentialAuthParamStaticBearer(OpenAI.RotateVaultCredentialAuthParamStaticBearer)
        indirect case rotateVaultCredentialAuthParamEnvironmentVariable(OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable)
        case other(JSON)
    }
}

extension OpenAI.RotateVaultCredentialAuthParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static_bearer") {
                    return .rotateVaultCredentialAuthParamStaticBearer(try OpenAI.RotateVaultCredentialAuthParamStaticBearer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("environment_variable") {
                    return .rotateVaultCredentialAuthParamEnvironmentVariable(try OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_oauth") { return .rotateVaultCredentialAuthParamMcpOauth(try OpenAI.RotateVaultCredentialAuthParamMcpOauth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rotateVaultCredentialAuthParamMcpOauth(let value): try OpenAI.RotateVaultCredentialAuthParamMcpOauth.coder.json(value)
                case .rotateVaultCredentialAuthParamStaticBearer(let value): try OpenAI.RotateVaultCredentialAuthParamStaticBearer.coder.json(value)
                case .rotateVaultCredentialAuthParamEnvironmentVariable(let value): try OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
