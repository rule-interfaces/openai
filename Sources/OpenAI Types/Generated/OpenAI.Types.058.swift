public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum CreateVaultCredentialAuthParam: Hashable, Sendable, JSON.Coded {
        indirect case createVaultCredentialAuthParamMcpOauth(OpenAI.CreateVaultCredentialAuthParamMcpOauth)
        indirect case createVaultCredentialAuthParamStaticBearer(OpenAI.CreateVaultCredentialAuthParamStaticBearer)
        indirect case createVaultCredentialAuthParamEnvironmentVariable(OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable)
        case other(JSON)
    }
}

extension OpenAI.CreateVaultCredentialAuthParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("environment_variable") {
                    return .createVaultCredentialAuthParamEnvironmentVariable(try OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_oauth") { return .createVaultCredentialAuthParamMcpOauth(try OpenAI.CreateVaultCredentialAuthParamMcpOauth.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("static_bearer") {
                    return .createVaultCredentialAuthParamStaticBearer(try OpenAI.CreateVaultCredentialAuthParamStaticBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createVaultCredentialAuthParamMcpOauth(let value): try OpenAI.CreateVaultCredentialAuthParamMcpOauth.coder.json(value)
                case .createVaultCredentialAuthParamStaticBearer(let value): try OpenAI.CreateVaultCredentialAuthParamStaticBearer.coder.json(value)
                case .createVaultCredentialAuthParamEnvironmentVariable(let value): try OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
